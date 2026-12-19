# Colour, ambience and a living map (research 2026-12-19)

Luke sent three prompt ideas (TikTok @peakstop, 2026-12-19): Pixar colour to guide attention; maps that feel alive without hurting performance; a subagent "swarm". He picked **research + plan, no code yet**. Work lands in Phase 5 via the Roadmap's Parking lot. Related: [[AI & Game Workspace/References/Style Refs 2026-12-19]].

## 1. What Pixar does with colour (sources at the end)
- **Colour script.** Before production, every scene gets a small colour thumbnail so the hues follow the story: key moments vibrant, low moments muted (Finding Nemo goes muted in dark beats, brighter in happy ones).
- **Desaturate for low moods.** The Incredibles: Mr. Incredible's office is dull grey to show he's miserable.
- **Tint as a hint.** Toy Story 3: a yellow-green cast around Lotso warns he isn't as sweet as he looks.
- **Hold a colour back for the payoff.** WALL-E stays in tans and oranges and avoids green, so the plant hits hard.
- **Contrast pulls the eye.** The most saturated, highest-contrast thing in frame is what you look at. Complementary pairs (blue / orange) give the strongest pop.

## 2. GRIDFALL colour script (proposal)
| Moment | Colour | Why |
|---|---|---|
| Garage, no power (tutorial start) | Cold, desaturated steel and rust, dim | "Dead town" mood; nothing competes with the next step |
| Power back (solar fix) | Warm light floods in, saturation up a notch, machines' green lamps light | The first payoff — the world comes alive |
| Working at a machine | Pool of warm light on the work, surroundings a step darker | Eye goes to the billet / part |
| Rare part / reveal | Rarity colour glow — the only purple / gold in the scene | WALL-E rule: rarity colours never appear in the map, so they always punch |
| Small → big warehouse | Each new place a bit richer and brighter | Progress you can see |
| Raids / danger (later) | Sickly yellow-green tint on threats | Toy Story 3 hint |

## 3. Colour rules to apply
1. **Orange means "act here".** Safety orange only on things you can use (prompts, machine trim, the next objective). Walls, floors and props never use it.
2. **Walls are quiet.** The current rust-texture walls are the busiest, highest-contrast thing on screen and fight the machines. Lower their contrast and saturation; let machines carry the colour.
3. **Value pools.** Every station gets a warm light over its work area; the room between stations is a step darker.
4. **Hold back rarity colours** (purple, gold, cyan) from the map and props entirely.
5. **Per-zone ColorCorrection + Atmosphere** sets the mood per place (cheap; one effect each).
6. **Sky:** replace the default bright blue with a hazy Atmosphere, warmer near the horizon (Kessler Valley, post-Brownout).

## 4. What makes a Roblox map feel alive
- **Layered sound, not one loop.** A low "bed" loop for the space, then spot sounds placed in the world, then random one-shots so it never repeats exactly. A single looping track sounds fake quickly.
- **Mix so sounds don't fight.** Duvall Drive kept a dozen sounds playing without them competing by mixing them in groups.
- **Lighting carries mood.** Ambient / OutdoorAmbient set the colour of shadows; tweaking ambient, hue and saturation changes a scene's whole feel.
- **Small motion everywhere, all on the client.** Effects belong on the client; running them on the server blows up replication.

### GRIDFALL list (Kessler Valley garage → warehouse)
- **Sound bed:** low building hum + wind. **Spot:** fluorescent buzz, generator thrum, dripping pipe, rattling roof sheet. **One-shots (random 20–60 s):** distant train horn, crows, metal creak, far dog bark.
- **Motion:** ceiling fan, one flickering fluorescent, dust motes in window light shafts, a swinging hook chain, steam puff from a vent, the Market monitor's idle screen.
- **Reacts to the player:** room lights click on when you walk in; powered machines idle-hum and spin down when the power dies; chips from the mill stay on the floor a while and fade; cones / cans can be kicked; Merv's drone turns to look at you; the bench lamp clicks on when you sit (R27).

## 5. Performance rules (keep it cheap)
- **One client controller** (`AmbientLife`) finds tagged objects (CollectionService tags like `Fan`, `Flicker`, `DustShaft`, `SpotSound`) and only runs those within ~60 studs of the camera; everything else sleeps.
- **Client only.** No server tweens or particles for decoration.
- **Particles:** low rates, small counts. `:Emit()` skips Roblox's automatic quality scaling, so scale bursts by the player's graphics level in one helper. Spawn weather / dust only near the camera.
- **Lights:** few PointLights; prefer emissive Neon parts plus one real light per room.
- **Streaming:** keep StreamingEnabled on; client-made effects don't stream out unless parented under a server object, so parent them under the tagged part.
- **Pool** short-lived effects (chips, sparks) instead of create / destroy.
- **Budget check** with Ctrl+Shift+F2 (render stats) on the slowest device before shipping.

## 6. The "swarm" idea
The repo already has a crew (`/chunk`: scripter → tester → vault-keeper). Running several crews at once works only for chunks with no *Needs* that touch different files (today R23, R24, R28). Each crew still commits to `main`, so they'd run one after another at commit time, and usage goes up a lot. Recommendation: keep one crew per chunk; batch two independent chunks per session when Luke wants speed.

## Sources
- TED Ideas, "How color helps a movie tell its story" (color scripts, Incredibles, Toy Story 3, WALL-E).
- Animation Mentor on color scripts (Finding Nemo).
- CityTech OpenLab, "Focal point through color".
- Roblox Creator Docs, *Mystery of Duvall Drive — designing dark soundscapes*; Instance streaming docs.
- Roblox DevForum: AmbientSorcery environmental audio tutorial; Performance considerations (particles, `:Emit`); Bad Business animated-textures thread (effects client-side).
- ebur1n, "Creating Immersive Environments" (Roblox Developer, Medium).
