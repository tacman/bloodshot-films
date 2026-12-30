# Tumble

A half-metre box drops onto a concrete floor and lands on a corner. Then fifteen more pieces rain into a low
wooden tray, knock into each other and settle. Every third piece is a rubber ball. The pieces take three glazes in
turn: glossy ceramic, matte paint and polished metal.

- **Physics:** Bloodshot's `RigidWorld` (oriented boxes and spheres, a static floor plane and four static walls),
  simulated once at startup at 480 Hz substeps and baked to a `RigidTrack`. Every frame samples the track, so any
  frame renders on its own.
- **Picture:** MetalRT path tracing, 32 samples per pixel with denoising, two area lights and a slow push in.
  1920×1080 at 60 fps, 6 seconds.
- **Sound:** one modal strike per real impact, taken from the bake's contact events. Each strike's voice follows
  the piece's glaze (glass for glossy, wood for matte, metal for metal, felt for rubber). Smaller pieces ring
  higher. The strike's level follows the closing speed and its pan follows position. Hits on the tray knock like
  wood. Resting contacts stay silent: an impact needs a closing speed above 0.35 m/s, and each pair can sound at
  most every 70 ms. Mastered to −20 LUFS.

Built against Bloodshot `77223ff` (Blood 0.0.23).

Video: https://www.youtube.com/watch?v=mObcYD3FFPg (all films: [Bloodshot playlist](https://www.youtube.com/playlist?list=PLS3eb3sY_LwA))
