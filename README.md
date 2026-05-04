# foyer-shaders

Post-process shader presets for [foyer](https://github.com/foyer-frontend/foyer)
on Nintendo Switch.

Companion repo to `foyer-frontend/foyer-cores`. Each preset is a
small directory with a `preset.json` manifest plus one or more
GLSL ES 3.0 fragment shaders.

## Layout

```
presets/<name>/
├── preset.json     # passes + parameters + LUT manifest
├── pass-0.glsl     # fragment shader source (one per pass)
├── pass-N.glsl
└── *.png           # optional LUTs
```

`preset.json` schema (matches what `foyer`'s
`shared/libretro/shader.cpp` reads):

```json
{
  "passes": [
    { "fragment": "pass-0.glsl", "filter": "nearest",
      "params": { "intensity": 0.7 } }
  ],
  "luts": [
    { "name": "palette", "path": "palette.png", "filter": "linear" }
  ]
}
```

The `filter` field maps to `GL_LINEAR` / `GL_NEAREST` on the input
texture for that pass. `params` keys map 1:1 to `uniform float`
declarations in the fragment shader source.

## Available uniforms

The foyer player prepends a fixed preamble before every fragment:

```glsl
uniform sampler2D u_tex;       // previous-pass output (or original frame for pass 0)
uniform vec2      u_size;      // destination size in pixels
uniform vec2      u_orig;      // original emulator-frame size
uniform float     u_frame;     // frame counter (animated shaders)
in      vec2      v_uv;        // texcoord (0..1)
out     vec4      fragColor;
```

LUTs registered in `preset.json` bind to a uniform sampler called
`u_lut_<name>` in every pass.

## Releases

Tag pushes (`v*.*.*`) trigger
`.github/workflows/build-shaders.yml`, which:

1. zips each preset (`<name>.zip`).
2. assembles `manifest.json` (name / version / size / sha256 / url
   per preset, mirroring `foyer-cores/manifest.json`).
3. attaches everything to the GitHub release.

`foyer`'s `library/shader_installer` reads that manifest, lets the
user install / update presets from Settings → Display → Shader
presets, and unpacks each zip under `/foyer/shaders/<name>/`.

## Authoring a preset

1. Drop a `preset.json` and one or more `pass-N.glsl` files under
   `presets/<your-name>/`.
2. Optional: add `*.png` LUTs alongside the shaders.
3. Tag a release. The workflow builds your preset into a zip and
   publishes it.

## License

Each preset's source files keep their upstream license (most slang-
shaders entries are GPL or MIT). The aggregator workflow copies
each preset's LICENSE into the published zip; users are encouraged
to attribute as appropriate.
