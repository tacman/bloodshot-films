# Shatter

The celadon cup from Bloodshot's Celadon example falls onto an oak floor and breaks. The fall plays in real time, the
impact slows to an eighth of real speed, and the shards settle at full speed. Three shots: a three-quarter view of the
fall, a low close-up for the break, and a side view as it settles.

- **Fracture:** at first contact the cup's outer surface is cut by `fracture_voronoi_shell` into 34 shell shards,
  finest near the strike point, each thickened to 5.5 mm with chipped, bevelled edges.
- **Physics:** the fall follows a computed path (gravity plus a slow tumble) so the strike lands on the foot's edge.
  The shards then go to `RigidWorld` as convex hulls at the cup's pose and velocity, plus a burst away from the
  strike, baked at 480 Hz.
- **Floor:** rows of 14 cm boards with 2 mm gaps and staggered joints, each showing its own patch of Bloodshot's
  baked `oak_quartersawn` material.
- **Slow motion:** the film keeps its own table of sim time for every film millisecond, slowing to 1/8 around the
  break. Motion blur and sound both follow it.
- **Sound:** a low impact and two modal strikes (glass and bell) for the break, then one glass strike for each shard
  impact. Small shards ring higher. Each strike lands at its slowed film time. Mastered to −19 LUFS.

Built against Bloodshot `77223ff` (Blood 0.0.23).

Video: https://www.youtube.com/watch?v=ijRRQzB1Q5E (all films: [Bloodshot playlist](https://www.youtube.com/playlist?list=PLS3eb3sY_LwA))
