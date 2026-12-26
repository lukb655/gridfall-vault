-- DRAFT 13: changes today's map data (draft 12) into the proposal. Runs before the ground code.
do
local C = __mods.ValleyConfig
C.SCALE = 0.5
-- 1. squeeze the empty forest between the town and the harbor
local function W(y) if y<=840 then return y elseif y<1140 then return 840+(y-840)*0.6 else return y-120 end end
C.HEIGHT = 1280
local function pts(list, i) for _,p in list do p[i or 2]=W(p[i or 2]) end end
for _,r in C.ridges do pts(r.points) end
pts(C.ponds) pts(C.river.points) for _,s in C.streams do pts(s.points) end pts(C.lake.points) pts(C.islands)
for _,k in {"pads","garages","landmarks"} do for _,p in C[k] do p.y=W(p.y) end end
C.quarry.y=W(C.quarry.y) C.yard.y=W(C.yard.y)
for _,r in C.roads do pts(r.points) end pts(C.farmland)
C.beach.y=W(C.beach.y) pts(C.beach.inland) pts(C.beach.area)
pts(C.harbor.dock.area) pts(C.harbor.cranes) pts(C.harbor.stacks) pts(C.harbor.parts,3)
for _,k in {"woods","farms","hamlets","waterTowers","turbines","caves","camps"} do pts(C[k]) end
-- 2. flat valley floor, mountains as clear walls
C.roll.calm, C.roll.wild, C.roll.big, C.roll.mid, C.roll.small = 0.3, 0.7, 26, 14, 2
C.ridgeShape.foot, C.ridgeShape.hills = 1.45, 0.08
C.crags.chance = 0.14
local gone = {} for _,n in {"Hill 1-2","Hill 5-6","Hill 4-5","Hill 3-4","Hill 2-road","Hill 3-north","Hill 4-Factory","Middle ridge","West knob","River hill","Factory south","Jockeys south","North knob","Truck stop ridge","Regiment north","Regiment south","Quarry tail","Factory east","Airstrip hill","Lower road hill","Depot hill","Depot south","Ferry knob","South hill","South-west spur","North-east spur","Riverside knob","Point hill","Datacenter hill"} do gone[n]=true end
local keep={} for _,r in C.ridges do if not gone[r.name] then table.insert(keep,r) else gone[r.name]="hit" end end
for n,v in gone do assert(v=="hit",n) end
C.ridges=keep
-- 3. wide roads
local K=C.roadKinds
K.main.half,K.dirt.half,K.drive.half,K.street.half=24,14,12,10
K.main.grade,K.dirt.grade=0.1,0.2 K.main.blend,K.dirt.blend=100,90
for _,p in C.pads do if p.name=="Metal supplier" then p.x=511 elseif p.name=="Test range" then p.x=576 end end C.yard.x=576
C.garages[4].front="east" for _,r in C.roads do if r.name=="Garage 4 drive" then r.points={{638,477},{652,477},{671.7,478.1}} end end
C.massif.high,C.massif.top=620,410
-- 4. long gentle bends
local function resample(p,step) local o={p[1]} local left=step for i=1,#p-1 do local a,b=p[i],p[i+1] local l=math.sqrt((b[1]-a[1])^2+(b[2]-a[2])^2) local at=left while at<=l do table.insert(o,{a[1]+(b[1]-a[1])*at/l,a[2]+(b[2]-a[2])*at/l}) at+=step end left=at-l end table.insert(o,p[#p]) return o end
local function nearest(p,line) local bd,bp=math.huge,nil for i=1,#line-1 do local a,b=line[i],line[i+1] local dx,dy=b[1]-a[1],b[2]-a[2] local t=math.clamp(((p[1]-a[1])*dx+(p[2]-a[2])*dy)/math.max(dx*dx+dy*dy,1e-6),0,1) local q={a[1]+dx*t,a[2]+dy*t} local d=math.sqrt((q[1]-p[1])^2+(q[2]-p[2])^2) if d<bd then bd,bp=d,q end end return bd,bp end
local before={} for _,r in C.roads do before[r.name]=r.points end
local function sigma(r,p)
  if r.kind=="street" or r.kind=="rail" or r.kind=="drive" or #r.points<6 then return 0 end
  if r.name=="Summit road" then return 2 end
  if r.name=="Valley road" and p[2]>600 and p[2]<760 and p[1]<360 then return 3 end -- through the town
  if p[2]>1095 then return 4 end -- the harbor
  if r.name=="Valley road" and p[1]<300 and p[2]>700 then return 14 end return r.kind=="main" and 24 or 20
end
local done={}
for _,r in C.roads do
  local old=r.points local function join(p) for _,n in done do local d=nearest(p,before[n.name]) if d<4 then local _,q=nearest(p,n.fine) return {q[1],q[2]} end end return {p[1],p[2]} end
  local fine=resample(old,3) local a,b=join(old[1]),join(old[#old])
  local o={}
  for i,p in fine do local s=sigma(r,p) local reach=math.min(i-1,#fine-i) s=math.min(s,reach*3/2.2)
    if s<1 then o[i]={p[1],p[2]} else local k=math.min(math.ceil(2.2*s/3),reach) local sx,sy,w=0,0,0 for j=-k,k do local g=math.exp(-0.5*(j*3/s)^2) sx+=fine[i+j][1]*g sy+=fine[i+j][2]*g w+=g end o[i]={sx/w,sy/w} end end
  -- slide the ends onto the road they join
  local n=#o local da,db={a[1]-o[1][1],a[2]-o[1][2]},{b[1]-o[n][1],b[2]-o[n][2]}
  for i=1,n do local f,g=math.max(0,1-(i-1)/14),math.max(0,1-(n-i)/14) if n<28 then f,g=1-(i-1)/(n-1),(i-1)/(n-1) end o[i][1]+=da[1]*f+db[1]*g o[i][2]+=da[2]*f+db[2]*g end
  r.fine=o local slim={} for i=1,n,(r.kind=="drive" or r.kind=="street") and 2 or 4 do table.insert(slim,o[i]) end if (o[n][1]-slim[#slim][1])^2+(o[n][2]-slim[#slim][2])^2<36 and #slim>2 then table.remove(slim) end table.insert(slim,o[n]) r.points=slim
  table.insert(done,r)
end
-- 5. the missing link: factory road <-> rail depot, so the big trip is a circle
local fr,dl for _,r in C.roads do if r.name=="Factory road" then fr=r.fine elseif r.name=="Depot loop" then dl=r.fine end end
local _,j1=nearest({722,652},fr) local _,j2=nearest({462,W(868)},dl)
local link={name="River road",kind="main",points={j1,{708,684},{698,720},{688,760},{674,800},{650,832},{626,848},{600,856},{560,855},{510,852},j2}}
local at for i,r in C.roads do if r.name=="Truck road" then at=i end end
table.insert(C.roads,at,link)
end
