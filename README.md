# Bloodshot films

Short experiments made with [Bloodshot](https://github.com/anomalyco/bloodshot), the code-first film studio written
in [Blood](https://github.com/anomalyco/blood). Each film is one `.blood` file that compiles to a single native
binary. Run that binary to preview the film, render stills, or render the movie with its sound.

This is an unofficial collection and isn't affiliated with Anomaly. Bloodshot is pre-1.0 and changes fast, so each
film notes the Bloodshot commit it was built against.

All videos are in the [Bloodshot playlist](https://www.youtube.com/playlist?list=PLS3eb3sY_LwA).

| Film | What it shows | Video |
|---|---|---|
| [Tumble](films/tumble/) | Boxes and balls with different glazes drop into a wooden tray: rigid-body physics, path tracing, and a hit sound for every impact | [YouTube](https://www.youtube.com/watch?v=mObcYD3FFPg) |
| [Shatter](films/shatter/) | The Celadon cup falls and breaks: Voronoi shell fracture, rigid-body shards, a slow-motion ramp at the break, and a ceramic strike for every shard impact | [YouTube](https://www.youtube.com/watch?v=ijRRQzB1Q5E) |

## Build a film

You need a Bloodshot checkout set up for your machine (macOS 15+ on Apple Silicon, or Linux x86_64). See its
[setup guide](https://github.com/anomalyco/bloodshot/blob/dev/docs/setup.md).

```sh
./build.sh tumble ~/sites/bloodshot     # copy the film into the checkout and compile it
~/sites/bloodshot/target/tumble --preview                    # live scrubber (no sound; path-traced, so not real time)
~/sites/bloodshot/target/tumble -o tumble.mp4                # the movie, with sound
~/sites/bloodshot/target/tumble --strip strip.png --frames 8 # a contact sheet
~/sites/bloodshot/target/tumble --previs -o previs.mp4         # quick 960x540 check, no sound
```

The compiled binary links only system frameworks on macOS. Copy it to another Apple Silicon Mac and it runs there,
with nothing installed.

## License

MIT. See [LICENSE](LICENSE).
