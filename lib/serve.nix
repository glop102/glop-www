# Preview for a static site: serves sites/<name>/www from the working tree, not
# the store, so edits show up on reload.
{
  writeShellApplication,
  caddy,
  git,
}:
name:
writeShellApplication {
  name = "serve-${name}";
  runtimeInputs = [
    caddy
    git
  ];
  text = ''
    port="''${1:-8080}"
    www="$(git rev-parse --show-toplevel)/sites/${name}/www"
    if [ ! -d "$www" ]; then
      echo "No $www; run this inside the glop-www repo." >&2
      exit 1
    fi
    echo "Serving $www on http://localhost:$port"
    exec caddy file-server --root "$www" --listen "127.0.0.1:$port"
  '';
}
