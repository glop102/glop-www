{ runCommandLocal, mkServe }:
{
  webroot = runCommandLocal "glop-tech-webroot" { } ''
    cp -r ${./www} $out
  '';
  serve = mkServe "glop-tech";
}
