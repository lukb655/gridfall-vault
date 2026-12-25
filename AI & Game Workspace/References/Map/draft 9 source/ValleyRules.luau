--!native
--!optimize 2
-- ValleyRules.luau  (ModuleScript, ServerScriptService > Server)
-- MAP2: the shape of the greybox valley. PURE MATHS (no Roblox objects), so it is tested
-- offline and drawn as preview pictures. Numbers: Shared > Data > ValleyConfig.
-- local V = ValleyRules.new(Config); V.height(x, z), V.block(...), V.blocks(), V.trees() ...
--
-- ELI5: ask it "how high is the ground here?" and it adds up hills, ridges, river and roads.

local ValleyRules = {}

local BIN = 256 -- studs: near things are looked up per square, so far ones cost nothing
local FRONT = { north = { 0, -1 }, south = { 0, 1 }, west = { -1, 0 }, east = { 1, 0 } }

local floor, sqrt, min, max, abs, noise = math.floor, math.sqrt, math.min, math.max, math.abs, math.noise

local function smooth(t)
	t = if t < 0 then 0 elseif t > 1 then 1 else t
	return t * t * (3 - 2 * t)
end

-- A repeatable 0..1 number for a spot.
local function hash(a, b, seed)
	local n = math.sin(a * 127.1 + b * 311.7 + seed * 74.7) * 43758.5453
	return n - floor(n)
end

-- Round off a line's corners (Catmull-Rom); every value of a point is carried along.
local function curve(points, steps)
	local out = {}
	local n = #points
	for i = 1, n - 1 do
		local p0, p1, p2, p3 = points[max(i - 1, 1)], points[i], points[i + 1], points[min(i + 2, n)]
		for s = 0, steps - 1 do
			local t = s / steps
			local p = {}
			for k = 1, #p1 do
				local a, b, c, d = p0[k], p1[k], p2[k], p3[k]
				p[k] = 0.5 * (2 * b + (c - a) * t + (2 * a - 5 * b + 4 * c - d) * t * t + (3 * b - a - 3 * c + d) * t * t * t)
			end
			table.insert(out, p)
		end
	end
	table.insert(out, table.clone(points[n]))
	return out
end

-- Distance from a point to a piece of line, and how far along it (0..1).
local function toSegment(x, z, s)
	local dx, dz = s.bx - s.ax, s.bz - s.az
	local t = ((x - s.ax) * dx + (z - s.az) * dz) / s.len2
	t = if t < 0 then 0 elseif t > 1 then 1 else t
	local ox, oz = x - (s.ax + dx * t), z - (s.az + dz * t)
	return sqrt(ox * ox + oz * oz), t
end

local function segment(a, b)
	return { ax = a[1], az = a[2], bx = b[1], bz = b[2], len2 = max((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2, 1e-6) }
end

local NONE = {}
local function newBins()
	local bins = {}
	local self = {}
	function self.add(item, x1, z1, x2, z2, reach)
		for i = floor((min(x1, x2) - reach) / BIN), floor((max(x1, x2) + reach) / BIN) do
			for j = floor((min(z1, z2) - reach) / BIN), floor((max(z1, z2) + reach) / BIN) do
				local key = i * 4096 + j
				local list = bins[key]
				if not list then
					list = {}
					bins[key] = list
				end
				table.insert(list, item)
			end
		end
	end
	function self.at(x, z)
		return bins[floor(x / BIN) * 4096 + floor(z / BIN)] or NONE
	end
	return self
end

function ValleyRules.new(Cfg, scale)
	scale = scale or Cfg.SCALE
	local V = {}
	local PX = Cfg.STUDS_PER_PIXEL * scale
	local TALL = sqrt(scale) -- a smaller map gets lower ridges, or they'd turn into walls
	local WATER, SEED = Cfg.WATER, Cfg.SEED
	local MID_X, MID_Y = Cfg.WIDTH / 2, Cfg.HEIGHT / 2

	local function sx(px)
		return (px - MID_X) * PX
	end
	local function sz(py)
		return (py - MID_Y) * PX
	end
	V.scale, V.px, V.sx, V.sz = scale, PX, sx, sz
	V.halfX, V.halfZ = floor(MID_X * PX / BIN + 0.5) * BIN, floor(MID_Y * PX / BIN + 0.5) * BIN

	local function toStuds(points)
		local out = {}
		for i, p in points do
			local q = table.clone(p)
			q[1], q[2] = sx(p[1]), sz(p[2])
			out[i] = q
		end
		return out
	end

	---------------------------------------------------------------- big shapes

	local RS = Cfg.ridgeShape
	local ridgeBins = newBins()
	for id, ridge in Cfg.ridges do
		local line = curve(toStuds(ridge.points), 6)
		local along = 0
		local f, l = line[1], line[#line]
		local cx, cz = l[1] - f[1], l[2] - f[2]
		local cl = sqrt(cx * cx + cz * cz)
		local wide = 0
		for _, p in ridge.points do
			wide += p[4] / #ridge.points
		end
		local small = math.clamp(wide / 46, 0.4, 1)
		ridge.face = { cx / cl, cz / cl, small }
		for i = 1, #line - 1 do
			local a, b = line[i], line[i + 1]
			local s = segment(a, b)
			s.id, s.ha, s.hb = id, a[3] * TALL, b[3] * TALL
			local fat = RS.wide * (if ridge.face[3] < 0.6 then 1.22 else 1)
			s.wa, s.wb = a[4] * PX * fat, b[4] * PX * fat
			s.from, s.len = along, sqrt(s.len2)
			along += s.len
			ridgeBins.add(s, a[1], a[2], b[1], b[2], max(s.wa, s.wb) * RS.foot * 1.3 + RS.bend * PX * 1.5)
		end
	end

	-- How much the ridges lift the ground here (0 = none). Side spurs and hollows run down
	-- from the crest, the crest itself rises and dips, and low foothills spread at the bottom.
	local best, hit = {}, {}
	local BEND, KINK = RS.bend * PX, RS.kink * PX
	local L1, L2, SPUR, DIP = RS.bendSize * PX, RS.kinkSize * PX, RS.spurSize * PX, RS.dipSize * PX
	local function ridgeAt(x, z)
		local list = ridgeBins.at(x, z)
		if #list == 0 then
			return 0
		end
		-- bend the whole picture a little, so no ridge is a straight tube
		local wx = x + BEND * noise(x / L1, z / L1, SEED + 3.3) + KINK * noise(x / L2, z / L2, SEED + 8.1)
		local wz = z + BEND * noise(x / L1, z / L1, SEED + 53.3) + KINK * noise(x / L2, z / L2, SEED + 58.1)
		table.clear(best)
		for _, s in list do
			local d, t = toSegment(wx, wz, s)
			local r = d / (s.wa + (s.wb - s.wa) * t)
			local old = best[s.id]
			if not old or r < old then
				best[s.id] = r
			end
		end
		-- average the nearby pieces of crest, so there is no crease where the closest one changes
		for id in best do
			local h = hit[id] or {}
			hit[id] = h
			h[1], h[2], h[3], h[4] = 0, 0, 0, 0
		end
		for _, s in list do
			local d, t = toSegment(wx, wz, s)
			local wide = s.wa + (s.wb - s.wa) * t
			local r = d / wide
			local w = math.exp(-(r - best[s.id]) / (0.03 + 0.10 * best[s.id])) * s.len
			if w > 1e-5 then
				local h = hit[s.id]
				local side = ((s.bx - s.ax) * (wz - s.az) - (s.bz - s.az) * (wx - s.ax)) / s.len / wide
				h[1] += w * (s.ha + (s.hb - s.ha) * t)
				h[2] += w * (s.from + s.len * t)
				h[3] += w * math.clamp(side * 3, -1, 1)
				h[4] += w
			end
		end
		for id in best do
			local h = hit[id]
			h[1], h[2], h[3] = h[1] / h[4], h[2] / h[4], h[3] / h[4]
		end
		local sum = 0
		for id, r in best do
			local h = hit[id]
			local f = Cfg.ridges[id].face
			local u, v = (wx * f[1] + wz * f[2]) / (0.45 + 0.55 * f[3]), (wz * f[1] - wx * f[2]) / (0.45 + 0.55 * f[3])
			-- hollows run down across the ridge: short steps along it, long ones across it
			local spur = 1.15 * noise(u / SPUR, v / (SPUR * 2.6), id * 3.1 + SEED) + 0.45 * noise(u / SPUR * 2.1, v / SPUR, id * 5.3 + SEED)
			spur = max(spur, -0.62) * (0.45 + 0.55 * f[3])
			local q = r * (1 + RS.spur * spur * min(1, r * 1.7))
			local peak = h[1] * (1 + RS.dip * noise(u / DIP, v / (DIP * 2), id * 9.1 + SEED) + 0.4 * RS.dip * noise(u / DIP * 3, v / DIP, id * 2.7 + SEED))
			local lift = 0
			if q < 1 then
				local p = 1 - q
				lift = peak * (0.35 * p + 0.65 * p * p * (3 - 2 * p)) -- a firm crest, not a dome
			end
			local out = r / RS.foot
			if out < 1 then
				local p = 1 - out
				lift += peak * RS.hills * p * p * (1 + 0.9 * noise(x / 480, z / 480, SEED + 27.1))
			end
			sum += lift * lift * lift
		end
		return if sum > 0 then sum ^ (1 / 3) else 0
	end

	-- Kessler Reservoir: + = studs from the shore on land, - = out in the lake.
	local shore = toStuds(Cfg.lake.points)
	local function shoreDistance(x, z)
		local inside, closest = false, math.huge
		local j = #shore
		for i = 1, #shore do
			local a, b = shore[i], shore[j]
			if (a[2] > z) ~= (b[2] > z) and x < (b[1] - a[1]) * (z - a[2]) / (b[2] - a[2]) + a[1] then
				inside = not inside
			end
			local dx, dz = b[1] - a[1], b[2] - a[2]
			local t = ((x - a[1]) * dx + (z - a[2]) * dz) / (dx * dx + dz * dz)
			t = if t < 0 then 0 elseif t > 1 then 1 else t
			local ox, oz = x - a[1] - dx * t, z - a[2] - dz * t
			closest = min(closest, ox * ox + oz * oz)
			j = i
		end
		closest = sqrt(closest)
		return if inside then -closest else closest
	end
	V.shoreDistance = shoreDistance

	local massifRiver = {}
	do
		local line = curve(toStuds(Cfg.river.points), 2)
		for i = 1, 56 do
			massifRiver[i] = segment(line[i], line[i + 1])
		end
	end

	local R = Cfg.roll
	local calmX, calmZ, calmR = sx(R.calmX), sz(R.calmY), R.calmR * PX

	-- The smooth, slow-changing part: fields, ridges and lake. -> height, ridge lift, shore distance
	local function land(x, z)
		local out = sqrt((x - calmX) ^ 2 + (z - calmZ) ^ 2) / calmR
		local wild = R.calm + (R.wild - R.calm) * smooth((out - 0.85) / 0.6)
		local y = R.base + wild * (R.big * noise(x / 1700, z / 1700, SEED + 0.5) + R.mid * noise(x / 620, z / 620, SEED + 5.5))
			+ R.small * noise(x / 170, z / 170, SEED + 9.5)
		local dry = WATER + 10
		if y < dry + 8 then -- fields never dip under the water: ease off instead
			y = dry + 8 * math.exp((y - dry - 8) / 8)
		end
		local lift = ridgeAt(x, z)
		local M = Cfg.massif
		local md = sqrt((x - sx(M.x)) ^ 2 + (z - sz(M.y)) ^ 2) / PX
		if md < M.reach * 1.25 then
			md *= 1 + 0.16 * noise(x / 1500, z / 1500, SEED + 91.3) + 0.07 * noise(x / 520, z / 520, SEED + 95.3)
			local near, bank = math.huge, 0
			for _, s in massifRiver do
				local d = toSegment(x, z, s)
				if d < near then
					near, bank = d, (s.bx - s.ax) * (z - s.az) - (s.bz - s.az) * (x - s.ax)
				end
			end
			if bank < 0 then
				near = 0 -- only the north-west side of the river is raised
			end
			md = max(md - M.flat, 0) -- a small level top
			local p = max(0, 1 - md / M.reach)
			local m = M.high * p ^ M.steep
			if md < M.topReach then
				local q = 1 - md / M.topReach
				m += M.top * (0.4 * q + 0.6 * q * q * (3 - 2 * q))
			end
			m *= smooth(near / PX / M.river)
			-- hollows run down from the top
						local fold = noise(x / 1150, z / 1150, SEED + 99.1) + 0.55 * noise(x / 520, z / 520, SEED + 97.7) + 0.07 * noise(x / 230, z / 230, SEED + 93.7)
			m *= 1 + 0.42 * fold * smooth((md - M.flat) / 110)
			lift = (lift ^ 2.2 + max(m, 0) ^ 2.2) ^ (1 / 2.2)
		end
		y += lift
		local from = shoreDistance(x, z)
		local beach = Cfg.lake.shore * PX
		if from <= 0 then
			y = WATER - 3 - min(Cfg.lake.deep, -from * 0.16)
		elseif from < beach then
			y = WATER + 3 + (y - WATER - 3) * smooth(from / beach)
		end
		if from < 0 then
			for _, i in Cfg.islands do
				local ex, ez = (x - sx(i[1])) / (i[3] * PX), (z - sz(i[2])) / (i[4] * PX)
				local r = sqrt(ex * ex + ez * ez) + 0.09 * noise(x / 240, z / 240, SEED + 31.3)
				if r < 1.3 then
					y = max(y, WATER + i[5] * (1 - r * r))
				end
			end
		end
		return y, lift, from
	end
	V.land = land

	---------------------------------------------------------------- rivers, flat places, roads

	local riverBins = newBins()
	V.rivers = {}
	local function addRiver(r)
		local line = curve(toStuds(r.points), 4)
		local half, bank = max(r.width * PX / 2, 14), r.bank * PX
		table.insert(V.rivers, { line = line, half = half })
		for i = 1, #line - 1 do
			local s = segment(line[i], line[i + 1])
			s.half, s.bank = half, bank
			riverBins.add(s, s.ax, s.az, s.bx, s.bz, half + bank)
		end
	end
	addRiver(Cfg.river)
	for _, r in Cfg.streams do
		addRiver(r)
	end

	-- -> studs from the nearest river's edge (- = in the water), or a big number
	local function riverAt(x, z)
		local edge, bank = math.huge, 1
		for _, s in riverBins.at(x, z) do
			local e = toSegment(x, z, s) - s.half
			if e < edge then
				edge, bank = e, s.bank
			end
		end
		return edge, bank
	end
	V.riverEdge = riverAt

	-- Rock outcrops: one maybe per square, somewhere inside it. -> studs it adds here
	local G = Cfg.crags
	local function cragAt(x, z)
		local gx, gz = floor(x / G.gap), floor(z / G.gap)
		local lift = 0
		for i = gx - 1, gx + 1 do
			for j = gz - 1, gz + 1 do
				if hash(i, j, 21) < G.chance then
					local h = G.low + (G.high - G.low) * hash(i, j, 22)
					local r = h * (1.3 + hash(i, j, 23))
					local dx, dz = x - (i + hash(i, j, 24)) * G.gap, z - (j + hash(i, j, 25)) * G.gap
					local d = sqrt(dx * dx + dz * dz) / r
					if d < 1.5 then
						d += 0.35 * noise(x / 34, z / 34, SEED + 71.1)
						if d < 1 then
							lift = max(lift, h * smooth((1 - d) * 1.9))
						end
					end
				end
			end
		end
		return lift
	end
	local ponds = {}
	for i, p in Cfg.ponds do
		ponds[i] = { x = sx(p[1]), z = sz(p[2]), r = p[3] * PX }
	end

	local padBins = newBins()
	V.pads = {}
	local function addPad(p)
		p.cos, p.sin = math.cos(math.rad(p.turn or 0)), math.sin(math.rad(p.turn or 0))
		table.insert(V.pads, p)
		local reach = sqrt(p.hx * p.hx + p.hz * p.hz) + p.blend
		padBins.add(p, p.x, p.z, p.x, p.z, reach)
	end
	for _, p in Cfg.pads do
		addPad({ name = p.name, x = sx(p.x), z = sz(p.y), hx = p.w * PX, hz = p.d * PX, turn = p.turn, y = p.h, blend = p.blend or Cfg.padBlend, material = p.material or "Concrete" })
	end
	V.garages = {}
	for i, g in Cfg.garages do
		local f = FRONT[g.front]
		V.garages[i] = { x = sx(g.x), z = sz(g.y), y = 0, fx = f[1], fz = f[2] }
		addPad({ name = "Garage " .. i, x = sx(g.x), z = sz(g.y), hx = Cfg.garageFlat, hz = Cfg.garageFlat, y = 0, blend = Cfg.garageBlend, material = "Mud", garage = true })
	end
	V.yard = { x = sx(Cfg.yard.x), y = 0, z = sz(Cfg.yard.y) }

	local function padDistance(p, x, z)
		local dx, dz = x - p.x, z - p.z
		local ox = max(abs(dx * p.cos + dz * p.sin) - p.hx, 0)
		local oz = max(abs(dz * p.cos - dx * p.sin) - p.hz, 0)
		return sqrt(ox * ox + oz * oz)
	end

	local roadBins = newBins()
	V.roads = {}

	-- Adds rivers, flat places and roads to the smooth land. -> height, material or nil
	local function finish(x, z, y, from)
		local mat, outcrop = nil, false
		local edge, bank = riverAt(x, z)
		if from > 60 and edge > 30 then
			local crag = cragAt(x, z)
			if crag > 0 then
				y += crag
				if crag > 7 then
					mat, outcrop = "Rock", true
				end
			end
		end
		for _, p in ponds do
			local dx, dz = x - p.x, z - p.z
			if abs(dx) < p.r * 3.2 and abs(dz) < p.r * 3.2 then
				local d = sqrt(dx * dx + dz * dz) / p.r + 0.3 * noise(x / 90, z / 90, SEED + 81.3)
				if d < 1 then
					y, mat = WATER - 2 - 8 * (1 - d), "Sand"
				elseif d < 3 then
					y = WATER + 1 + (y - WATER - 1) * smooth((d - 1) / 2)
					mat = if d < 1.12 then "Sand" else nil
				end
			end
		end
		if from > 0 and edge < bank then
			if edge < 0 then
				y, mat = WATER - 8 - min(6, -edge * 0.2), "Sand"
			else
				y = WATER + 3 + (y - WATER - 3) * smooth(edge / bank)
				if edge < 14 then
					mat = "Sand"
				end
			end
		end
		local q = Cfg.quarry
		local qr = sqrt((x - sx(q.x)) ^ 2 + (z - sz(q.y)) ^ 2) / (q.r * PX)
		if qr < 1.35 then
			local rim = 40
			y = rim + (y - rim) * smooth((qr - 1) / 0.35)
			if qr < 1 then
				y = rim - q.deep * min(1, floor((1 - qr) * 1.35 * q.steps + 1) / q.steps)
				mat = "Rock"
			end
		end
		for _, p in padBins.at(x, z) do
			local d = padDistance(p, x, z)
			if edge <= 0 then
				continue -- never pave over a river
			elseif d <= 0 then
				y, mat = p.y, p.material
			elseif d < p.blend and edge > 0 then
				y = p.y + (y - p.y) * smooth(d / p.blend)
				if outcrop and d < p.blend * 0.6 then
					mat = nil -- levelled: no rock left to see
				end
			end
		end
		local dry = smooth((edge - 6) / 40) -- bridges cross the river: the ground doesn't
		local close, w = math.huge, nil
		local roadY, kind = 0, nil
		for _, s in roadBins.at(x, z) do
			local d, t = toSegment(x, z, s)
			local r = d - s.kind.half
			if r < s.kind.blend and r < close then
				close, roadY, kind = r, s.ya + (s.yb - s.ya) * t, s.kind
			end
		end
		if kind then
			w = (1 - smooth((close - 3) / (kind.blend - 3))) * dry
			y += (roadY - y) * w
			if outcrop and w > 0.35 then
				mat = nil
			end
			if close <= 0 and dry > 0.5 then
				mat = kind.material
			end
		end
		for _, p in padBins.at(x, z) do -- a track may not tilt the ground under a garage
			if p.garage then
				y = p.y + (y - p.y) * smooth(padDistance(p, x, z) / 24)
			end
		end
		return y, mat
	end

	function V.height(x, z)
		local y, _, from = land(x, z)
		return (finish(x, z, y, from))
	end

	local function insidePad(x, z)
		for _, p in padBins.at(x, z) do
			if padDistance(p, x, z) <= 0 then
				return p
			end
		end
		return nil
	end
	V.insidePad = insidePad

	local function roadDistance(x, z)
		local d = math.huge
		for _, s in roadBins.at(x, z) do
			d = min(d, (toSegment(x, z, s)) - s.kind.half)
		end
		return d
	end
	V.roadDistance = roadDistance

	-- Lay the roads one by one: follow the ground, then smooth out the bumps.
	for _, road in Cfg.roads do
		local kind = Cfg.roadKinds[road.kind]
		local line = curve(toStuds(road.points), 6)
		local pts = { line[1] } -- even steps
		local step, left = 50, 50
		for i = 1, #line - 1 do
			local a, b = line[i], line[i + 1]
			local len = sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2)
			local at = left
			while at <= len do
				table.insert(pts, { a[1] + (b[1] - a[1]) * at / len, a[2] + (b[2] - a[2]) * at / len })
				at += step
			end
			left = at - len
		end
		if left < step * 0.6 then
			table.insert(pts, line[#line])
		else
			pts[#pts] = line[#line]
		end
		local n = #pts
		local y, pin, wet, least = {}, {}, {}, {}
		for i, p in pts do
			local x, z = p[1], p[2]
			y[i] = V.height(x, z)
			wet[i] = riverAt(x, z) < 46
			least[i] = if wet[i] then WATER + 22 elseif shoreDistance(x, z) < 60 then WATER + 14 else WATER + 8
			pin[i] = insidePad(x, z) ~= nil or (roadDistance(x, z) < 4 and not wet[i])
			if not pin[i] then
				y[i] = max(y[i], least[i])
			end
		end
		for _ = 1, 60 do
			local old = table.clone(y)
			for i = 2, n - 1 do
				if not pin[i] then
					y[i] = max((old[i - 1] + old[i] * 2 + old[i + 1]) / 4, least[i])
				end
			end
		end
		for _ = 1, 400 do -- then flatten anything still too steep
			local worst = 0
			for i = 1, n - 1 do
				local len = sqrt((pts[i + 1][1] - pts[i][1]) ^ 2 + (pts[i + 1][2] - pts[i][2]) ^ 2)
				local over = abs(y[i + 1] - y[i]) - kind.grade * len
				if over > 0.01 then
					worst = max(worst, over)
					local up = if y[i + 1] > y[i] then 1 else -1
					local a, b = not pin[i], not pin[i + 1]
					if a and b then
						y[i] += up * over / 2
						y[i + 1] -= up * over / 2
					elseif a then
						y[i] += up * over
					elseif b then
						y[i + 1] -= up * over
					end
				end
			end
			if worst < 0.05 then
				break
			end
		end
		local entry = { name = road.name, kind = kind, kindName = road.kind, points = pts, y = y, wet = wet, pin = pin }
		table.insert(V.roads, entry)
		for i = 1, n - 1 do
			local s = segment(pts[i], pts[i + 1])
			s.ya, s.yb, s.kind = y[i], y[i + 1], kind
			roadBins.add(s, s.ax, s.az, s.bx, s.bz, kind.half + kind.blend)
		end
	end

	---------------------------------------------------------------- materials

	local F = Cfg.fields
	local FIELD = F.size * max(scale, 0.6)
	local function fieldAt(x, z)
		local gx, gz = floor(x / FIELD), floor(z / FIELD)
		local near, pick = math.huge, 1
		for i = gx - 1, gx + 1 do
			for j = gz - 1, gz + 1 do
				local cx, cz = (i + 0.15 + 0.7 * hash(i, j, 1)) * FIELD, (j + 0.15 + 0.7 * hash(i, j, 2)) * FIELD
				local d = abs(x - cx) + abs(z - cz) * 1.2 -- squarish patches, like real fields
				if d < near then
					near, pick = d, hash(i, j, 3)
				end
			end
		end
		return F.kinds[floor(pick * #F.kinds) + 1]
	end

	local woods = {}
	for i, w in Cfg.woods do
		woods[i] = { x = sx(w[1]), z = sz(w[2]), r = w[3] * PX }
	end
	-- Is this spot forest?
	local function wooded(x, z, lift)
		if lift > 70 * TALL + 60 * noise(x / 420, z / 420, SEED + 40.2) then
			return noise(x / 700, z / 700, SEED + 47.2) > -0.42 -- a few clearings
		end
		for _, w in woods do
			local d = (x - w.x) ^ 2 + (z - w.z) ^ 2
			if d < w.r * w.r and sqrt(d) / w.r + 0.5 * noise(x / 260, z / 260, SEED + 44.4) < 0.85 then
				return true
			end
		end
		return false
	end

	local function groundMaterial(x, z, y, lift, from, slope)
		if y < WATER + 5 then
			return "Sand"
		end
		if slope > 1 + 0.45 * noise(x / 190, z / 190, SEED + 61.7) then
			return "Rock"
		end
		if wooded(x, z, lift) then
			return "LeafyGrass"
		end
		if lift > 40 * TALL then
			return "Grass" -- nobody ploughs a mountainside
		end
		return fieldAt(x, z)
	end

	-- A square of ground: nx x nz spots, `step` studs apart, the first at x0, z0.
	-- -> heights[i][j], materials[i][j], lowest, highest. Used by the builder and the pictures.
	local LATTICE = 16
	function V.block(x0, z0, nx, nz, step)
		local cell = max(LATTICE, step)
		local lx, lz = math.ceil((nx - 1) * step / cell) + 1, math.ceil((nz - 1) * step / cell) + 1
		local H, L, D = {}, {}, {}
		for i = 0, lx do
			local h, l, d = table.create(lz + 1), table.create(lz + 1), table.create(lz + 1)
			for j = 0, lz do
				h[j + 1], l[j + 1], d[j + 1] = land(x0 + i * cell, z0 + j * cell)
			end
			H[i + 1], L[i + 1], D[i + 1] = h, l, d
		end
		local heights, mats = table.create(nx), table.create(nx)
		local low, high = math.huge, -math.huge
		for i = 1, nx do
			local gx = (i - 1) * step / cell
			local a = min(floor(gx), lx - 1)
			local tx = gx - a
			local h0, h1, l0, l1, d0, d1 = H[a + 1], H[a + 2], L[a + 1], L[a + 2], D[a + 1], D[a + 2]
			local x = x0 + (i - 1) * step
			local hs, ms = table.create(nz), table.create(nz)
			for j = 1, nz do
				local gz = (j - 1) * step / cell
				local b = min(floor(gz), lz - 1)
				local tz = gz - b
				local h00, h01, h10, h11 = h0[b + 1], h0[b + 2], h1[b + 1], h1[b + 2]
				local top, bottom = h00 + (h01 - h00) * tz, h10 + (h11 - h10) * tz
				local lift = (l0[b + 1] + (l0[b + 2] - l0[b + 1]) * tz) * (1 - tx) + (l1[b + 1] + (l1[b + 2] - l1[b + 1]) * tz) * tx
				local from = (d0[b + 1] + (d0[b + 2] - d0[b + 1]) * tz) * (1 - tx) + (d1[b + 1] + (d1[b + 2] - d1[b + 1]) * tz) * tx
				local z = z0 + (j - 1) * step
				local y, mat = finish(x, z, top + (bottom - top) * tx, from)
				if not mat then
					local slope = max(abs(h10 - h00), abs(h01 - h00)) / cell
					mat = groundMaterial(x, z, y, lift, from, slope)
				end
				hs[j], ms[j] = y, mat
				low, high = min(low, y), max(high, y)
			end
			heights[i], mats[i] = hs, ms
		end
		return heights, mats, low, high
	end

	---------------------------------------------------------------- grey boxes
	-- Each: { group, name, shape, x, y, z (the middle), sx, sy, sz, turn (degrees), color }

	function V.blocks()
		local out = {}
		local function add(group, name, shape, x, y, z, w, h, d, turn, color, tilt)
			table.insert(out, { group = group, name = name, shape = shape, x = x, y = y, z = z, sx = w, sy = h, sz = d, turn = turn or 0, color = color, tilt = tilt })
		end
		-- Stands on the ground (or `base`), sunk a little so no gap shows on a slope.
		local function stand(group, name, x, z, w, h, d, turn, color, base, shape)
			local y, sink = base, 0
			if not base then
				y, sink = V.height(x, z), 6
			end
			add(group, name, shape or "Block", x, y + (h - sink) / 2, z, w, h + sink, d, turn, color)
			return y
		end
		-- The spot (ox, oz pixels) from a flat place's middle, turned with it.
		local function on(pad, ox, oz)
			local a, b = ox * PX, oz * PX
			return pad.x + a * pad.cos - b * pad.sin, pad.z + a * pad.sin + b * pad.cos
		end
		local function padNamed(name)
			for _, p in V.pads do
				if p.name == name then
					return p
				end
			end
			error("no pad " .. name)
		end
		local function onPad(name, piece, ox, oz, w, h, d, color, shape, extraTurn)
			local p = padNamed(name)
			local x, z = on(p, ox, oz)
			stand(name, piece, x, z, w * PX, h, d * PX, -(p.turn or 0) + (extraTurn or 0), color, p.y, shape)
		end

		for i, g in V.garages do
			stand("Garages", "Garage" .. i, g.x, g.z, 40, 22, 40, 0, "garage", 0)
		end

		-- Datacenter: four giant halls, cooling fans on top
		for i = 0, 3 do
			onPad("Datacenter", "Hall", -46 + i * 31, 0, 22, 95, 64, "dark")
			for k = -2, 2 do
				local p = padNamed("Datacenter")
				local x, z = on(p, -46 + i * 31, k * 12)
				add("Datacenter", "Fan", "Cylinder", x, p.y + 95 + 8, z, 6 * PX, 16, 6 * PX, 0, "silo")
			end
		end

		-- Factory
		onPad("Factory", "Shed A", -33, -10, 54, 120, 36, "building")
		onPad("Factory", "Main hall", 24, -10, 40, 170, 46, "dark")
		onPad("Factory", "Shed B", -20, 29, 64, 80, 22, "roof")
		onPad("Factory", "Offices", 46, 26, 34, 60, 20, "building")
		for i = 0, 3 do
			onPad("Factory", "Tank", -46 + i * 12, 13, 8, 90, 8, "silo", "Cylinder")
		end
		for i = -1, 1 do
			local p = padNamed("Factory")
			local x, z = on(p, 24 + i * 15, -40)
			for k = 0, 3 do
				local h = if i == 0 then 105 else 95
				add("Factory", "Stack", "Cylinder", x, p.y + h * (k + 0.5), z, 46 - k * 4, h, 46 - k * 4, 0, if k % 2 == 1 and i == 0 then "stripe" else "tower")
			end
		end

		-- Nuclear plant: two cooling towers, two domes, turbine hall
		for i = 0, 1 do
			local p = padNamed("Nuclear plant")
			local x, z = on(p, -36, -20 + i * 40)
			for k, r in { 36, 31, 27, 25, 27 } do
				add("Nuclear plant", "Cooling tower", "Cylinder", x, p.y + 100 * (k - 0.5), z, r * PX, 100, r * PX, 0, "tower")
			end
			local dx, dz = on(p, 8 + i * 34, -20)
			add("Nuclear plant", "Reactor", "Cylinder", dx, p.y + 60, dz, 18 * PX, 120, 18 * PX, 0, "silo")
			add("Nuclear plant", "Dome", "Ball", dx, p.y + 120, dz, 18 * PX, 18 * PX, 18 * PX, 0, "silo")
		end
		onPad("Nuclear plant", "Turbine hall", 24, 22, 78, 100, 24, "dark")

		-- Smaller places
		onPad("23rd Regiment", "Hall", -9, 2, 22, 50, 16, "building")
		onPad("23rd Regiment", "Barracks", 14, -7, 12, 36, 8, "building")
		onPad("23rd Regiment", "Armory", 13, 8, 15, 36, 8, "dark")
		for _, s in { { 0, -19, 56, 1.2 }, { 0, 19, 56, 1.2 }, { 28, 0, 1.2, 38 }, { -28, -12, 1.2, 14 }, { -28, 12, 1.2, 14 } } do
			onPad("23rd Regiment", "Wall", s[1], s[2], s[3], 28, s[4], "roof")
		end
		onPad("Metal supplier", "Store", 2, -3, 14, 44, 9, "dark")
		onPad("Metal supplier", "Scrap", -9, 4, 4, 16, 4, "roof")
		onPad("Rail depot", "Depot", 0, 0, 64, 56, 14, "roof")
		for i, c in { "dark", "building", "building", "stripe", "building" } do
			local x, z = sx(438 + (i - 1) * 21), sz(927)
			stand("Rail depot", "Wagon", x, z, 16 * PX, 24, 40, 0, c)
		end
		onPad("Vehicle supplier", "Showroom", 0, -5, 38, 44, 18, "building")
		for i = 0, 3 do
			onPad("Vehicle supplier", "Truck", -15 + i * 10, 11, 2, 12, 3, "dark")
		end
		onPad("Truck stop", "Building", 0, 0, 28, 34, 12, "building")
		for i = 0, 3 do
			onPad("Grain elevator", "Silo", -16 + i * 11, 0, 9.5, 170, 9.5, "silo", "Cylinder")
		end
		onPad("Sawmill", "Mill", -8, 0, 30, 46, 14, "roof")
		onPad("Sawmill", "Shed", 17, 4, 12, 30, 9, "roof")
		onPad("Wire Jockeys", "Radio mast", -13, 0, 0.7, 330, 0.7, "stripe")
		for _, s in { { 0, -5, 8, 6 }, { 10, 0, 6, 5 }, { 1, 7, 8, 5 } } do
			onPad("Wire Jockeys", "Shack", s[1], s[2], s[3], 20, s[4], "building")
		end

		-- Town: rows of narrow buildings with uneven roofs, and the courthouse tower
		local lot = 62
		for r, row in Cfg.townRows do
			local ax, az, bx, bz = sx(row[1]), sz(row[2]), sx(row[3]), sz(row[4])
			local len = sqrt((bx - ax) ^ 2 + (bz - az) ^ 2)
			local n = max(floor(len / lot), 1)
			local turn = -math.deg(math.atan2(bz - az, bx - ax))
			for i = 1, n do
				local t = (i - 0.5) / n
				local x, z = ax + (bx - ax) * t, az + (bz - az) * t
				if roadDistance(x, z) > 40 and riverAt(x, z) > 50 then
					local h = 30 + floor(hash(r, i, 7) * 3) * 11
					stand("Town", "House", x, z, len / n - 2, h, 58, turn, if hash(r, i, 8) > 0.45 then "brick" else "house")
				end
			end
		end
		local cx, cz = sx(276), sz(697)
		stand("Town", "Courthouse", cx, cz, 110, 60, 90, 14, "brick")
		stand("Town", "Clock tower", cx, cz, 34, 150, 34, 14, "tower")

		-- Farms and hamlets
		for i, f in Cfg.farms do
			local x, z = sx(f[1]), sz(f[2])
			if roadDistance(x, z) > 45 and riverAt(x, z) > 50 then
				local turn = floor(hash(i, 1, 5) * 12) * 15
				local y = stand("Farms", "Barn", x, z, 70, 32, 44, turn, "barn")
				add("Farms", "Barn roof", "Block", x, y + 37, z, 72, 10, 26, turn, "roof")
				local a = math.rad(turn)
				local wx, wz = x + math.cos(a) * 58, z - math.sin(a) * 58
				stand("Farms", "Silo", wx, wz, 22, 62, 22, 0, "silo", nil, "Cylinder")
			end
		end
		for i, h in Cfg.hamlets do
			for k = 1, h[3] do
				local a = k * 2.4 + i
				local r = (3 + 4.2 * sqrt(k)) * PX * 0.72 + 20
				local x, z = sx(h[1]) + math.cos(a) * r, sz(h[2]) + math.sin(a) * r
				if roadDistance(x, z) > 32 and riverAt(x, z) > 40 and not insidePad(x, z) then
					local big = 34 + floor(hash(i, k, 9) * 3) * 8
					stand("Hamlets", "House", x, z, big, 24 + floor(hash(i, k, 6) * 2) * 10, 32, floor(hash(i, k, 4) * 6) * 15, "house")
				end
			end
		end

		-- Tall things to steer by
		for _, t in Cfg.waterTowers do
			local x, z = sx(t[1]), sz(t[2])
			local y = stand("Water towers", "Legs", x, z, 16, 90, 16, 0, "roof")
			add("Water towers", "Tank", "Cylinder", x, y + 105, z, 52, 40, 52, 0, "tower")
		end
		for i, t in Cfg.turbines do
			local x, z = sx(t[1]), sz(t[2])
			local y = stand("Turbines", "Mast", x, z, 12, 300, 12, 0, "tower", nil, "Cylinder")
			for k = 0, 2 do
				local a = math.rad(k * 120 + i * 37)
				add("Turbines", "Blade", "Block", x + math.sin(a) * 72, y + 296 + math.cos(a) * 72, z + 10, 10, 144, 3, 0, "tower", -math.deg(a))
			end
		end
		for i, c in Cfg.caves do
			local f = FRONT[c[3]]
			local x, z = sx(c[1]), sz(c[2])
			local wide, deep = if f[1] ~= 0 then 60 else 44, if f[1] ~= 0 then 44 else 60
			stand("Caves", "Cave " .. i, x, z, wide, 44, deep, 0, "cave")
		end
		for i, c in Cfg.camps do
			for k = 1, 3 do
				local a = k * 2.1 + i
				stand("Raider camps", "Tent", sx(c[1]) + math.cos(a) * 26, sz(c[2]) + math.sin(a) * 26, 14, 10, 18, floor(hash(i, k, 3) * 8) * 22, "tent")
			end
		end

		-- Bridges: a flat deck wherever a road crosses the river
		for _, road in V.roads do
			local i, n = 1, #road.points
			while i <= n do
				if road.wet[i] then
					local j = i
					while j < n and road.wet[j + 1] do
						j += 1
					end
					for k = max(i - 1, 1), min(j, n - 1) do
						local a, b = road.points[k], road.points[k + 1]
						local len = sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2)
						if len > 0.5 then
							local rise = road.y[k + 1] - road.y[k]
							table.insert(out, { group = "Bridges", name = road.name, shape = "Deck", ax = a[1], ay = road.y[k], az = a[2], bx = b[1], by = road.y[k + 1], bz = b[2],
								x = (a[1] + b[1]) / 2, y = road.y[k] + rise / 2, z = (a[2] + b[2]) / 2, sx = road.kind.half * 2 + 4, sy = 3, sz = len + 4, turn = 0, color = "roof" })
						end
					end
					i = j
				end
				i += 1
			end
		end
		return out
	end

	-- Treetops: { x, y (the ground), z, size }
	function V.trees()
		local T = Cfg.trees
		local gap = T.gap
		local out = {}
		for i = floor(-V.halfX / gap), floor(V.halfX / gap) do
			for j = floor(-V.halfZ / gap), floor(V.halfZ / gap) do
				local x, z = (i + 0.1 + 0.8 * hash(i, j, 11)) * gap, (j + 0.1 + 0.8 * hash(i, j, 12)) * gap
				if hash(i, j, 13) < T.chance and abs(x) < V.halfX and abs(z) < V.halfZ then
					local lift = ridgeAt(x, z)
					if wooded(x, z, lift) and roadDistance(x, z) > 34 and riverAt(x, z) > 24 and not insidePad(x, z) then
						local y = V.height(x, z)
						local steep = abs(V.height(x + 12, z) - y) + abs(V.height(x, z + 12) - y)
						if y > WATER + 8 and steep < 20 then
							table.insert(out, { x = x, y = y, z = z, size = T.low + (T.high - T.low) * hash(i, j, 14), pick = hash(i, j, 15) })
						end
					end
				end
			end
		end
		if #out > T.max then -- too many for the budget: keep an even spread, not one corner
			table.sort(out, function(a, b)
				return a.pick < b.pick
			end)
			for i = #out, T.max + 1, -1 do
				out[i] = nil
			end
		end
		return out
	end

	-- The hazy ridges past the edge: triangles { a, b, c, color }, each corner { x, y, z }.
	function V.farRidges()
		local out = {}
		for r, row in Cfg.far do
			local hx, hz = V.halfX + row.out, V.halfZ + row.out
			local around = 4 * (hx + hz)
			local n = floor(around / row.step)
			local crest, foot = {}, {}
			for i = 0, n - 1 do
				-- walk round a rounded box, so it never looks like a ring
				local a = i / n * math.pi * 2
				local c, s = math.cos(a), math.sin(a)
				local k = (abs(c) ^ 5 + abs(s) ^ 5) ^ (-1 / 5)
				local wander = 1 + 0.07 * noise(c * 3.1 + r * 9, s * 3.1, SEED)
				local px, pz = c * k * hx * wander, s * k * hz * wander
				local h = row.low + (row.high - row.low) * (0.5 + 0.9 * noise(c * 5.3, s * 5.3, SEED + r * 7) + 0.35 * noise(c * 17, s * 17, SEED + r * 13))
				local len = sqrt(px * px + pz * pz)
				crest[i] = { px, max(h, row.low * 0.7), pz }
				foot[i] = { px - px / len * row.foot, WATER - 30, pz - pz / len * row.foot }
			end
			for i = 0, n - 1 do
				local j = (i + 1) % n
				table.insert(out, { foot[i], foot[j], crest[i], row = r, color = row.color })
				table.insert(out, { foot[j], crest[j], crest[i], row = r, color = row.color })
			end
		end
		return out
	end

	-- Flat land from the map's edge out under the hazy ridges, so nobody sees the void.
	-- { x, y (its top), z, sx, sz, color }
	function V.skirt()
		local tile = Cfg.edge.tile
		local reach = Cfg.far[#Cfg.far].out
		local function cuts(half) -- the map's own edges are always a cut, so tiles never cover it
			local list = {}
			local n = math.ceil(reach / tile)
			for i = n, 1, -1 do
				table.insert(list, -half - i * reach / n)
			end
			local m = math.ceil(2 * half / tile)
			for i = 0, m do
				table.insert(list, -half + i * 2 * half / m)
			end
			for i = 1, n do
				table.insert(list, half + i * reach / n)
			end
			return list
		end
		local out = {}
		local xs, zs = cuts(V.halfX), cuts(V.halfZ)
		for i = 1, #xs - 1 do
			for j = 1, #zs - 1 do
				local x, z = (xs[i] + xs[i + 1]) / 2, (zs[j] + zs[j + 1]) / 2
				if abs(x) > V.halfX or abs(z) > V.halfZ then
					local ex, ez = math.clamp(x, -V.halfX + 8, V.halfX - 8), math.clamp(z, -V.halfZ + 8, V.halfZ - 8)
					local lake = shoreDistance(ex, ez) < 0
					table.insert(out, { x = x, y = if lake then WATER else WATER + 6, z = z, sx = xs[i + 1] - xs[i], sz = zs[j + 1] - zs[j], color = if lake then "lake" else "land" })
				end
			end
		end
		return out
	end

	-- Named places to jump to while testing: { name, x, y, z }
	function V.places()
		local out = {}
		for i, g in V.garages do
			table.insert(out, { name = "Garage " .. i, x = g.x + g.fx * 60, y = 0, z = g.z + g.fz * 60 })
		end
		for _, p in V.pads do
			if not p.garage then
				local x, z = p.x, p.z + p.hz + 70
				table.insert(out, { name = p.name, x = x, y = max(V.height(x, z), WATER + 2), z = z })
			end
		end
		local x, z = sx(470), sz(218)
		table.insert(out, { name = "Big ridge top", x = x, y = V.height(x, z), z = z })
		return out
	end

	return V
end

ValleyRules.curve = curve
ValleyRules.toSegment = toSegment

return ValleyRules
