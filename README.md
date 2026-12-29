# glop-www

Static websites. Each folder in `sites/` is one site: `www/` holds the files, and
`default.nix` returns two packages:

- `webroot`: the directory for the web server to serve
- `serve`: a local preview

| Site | Folder |
|---|---|
| erowiki.net | `sites/erowiki-net` |
| glop.tech | `sites/glop-tech` |

## Preview

From anywhere in the repo, then open http://localhost:8080:

```sh
nix run .#glop-tech.serve          # or, for another port: -- 8081
```

It serves the working tree, so edits show up on reload. To build what gets
deployed instead, use `nix build .#glop-tech.webroot`.

## Screenshots

With a preview running (it can stay in the background), take one with the
Chromium from the flake's pinned nixpkgs:

```sh
nix run --inputs-from . nixpkgs#chromium -- --headless --hide-scrollbars \
  --user-data-dir="$(mktemp -d)" --window-size=1280,800 \
  --screenshot=/tmp/shot.png http://localhost:8080/projects/
```

- On Ubuntu, Chromium from Nix aborts with a "SUID sandbox helper" error. Add
  `--no-sandbox`, and then only open these local previews with it.
- Each run has its own `--user-data-dir`, so several can run at once.

## Adding media

This repo is public and git keeps every version forever, so shrink files and
strip their metadata (phones record GPS coordinates) *before* committing. No
git-lfs: Nix's `github:` inputs would get the pointer files instead.

```sh
magick in.jpg -auto-orient -strip -quality 70 out.avif
ffmpeg -i in.mp4 -map_metadata -1 -c:v libsvtav1 -preset 4 -crf 36 \
  -pix_fmt yuv420p10le -c:a aac -b:a 96k -movflags +faststart out.mp4
```

## Adding a site

Copy the layout of `sites/glop-tech`, then add a line for it in `flake.nix`. A site
with a build step can do it in its `default.nix`, as long as `webroot` is still a
directory of files to serve.
