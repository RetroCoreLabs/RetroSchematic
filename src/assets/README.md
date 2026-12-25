# Icon files

`RetroSchematic.svg` is the drawing. Everything else here is made from it and committed, so
the GitHub build only copies files and never draws or installs a drawing tool.

| File | Used by |
|---|---|
| `RetroSchematic.ico` | the windows of the desktop program, and the documentation site |
| `RetroSchematic.png` | the README at the top of the repository |
| `icons/RetroSchematic-<size>.png` (16, 32, 128, 256, 512, 1024) | the Mac icon file is made from them |
| `RetroSchematic.icns` | the macOS application bundle (the release workflow copies it in) |

## After changing the drawing

Make the files again and commit them with the drawing. With Inkscape and `png2icns`
(package `icnsutils`) on Linux or WSL, from this folder:

```sh
for s in 16 32 128 256 512 1024; do
  inkscape RetroSchematic.svg --export-type=png --export-width=$s --export-height=$s \
           --export-filename=icons/RetroSchematic-$s.png
done
png2icns RetroSchematic.icns icons/RetroSchematic-16.png icons/RetroSchematic-32.png \
         icons/RetroSchematic-128.png icons/RetroSchematic-256.png \
         icons/RetroSchematic-512.png icons/RetroSchematic-1024.png
```

`RetroSchematic.ico` and `RetroSchematic.png` are made from the same drawing with any tool
that writes those formats.
