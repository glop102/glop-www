{ runCommandLocal, mkServe }:
{
  webroot = runCommandLocal "erowiki-net-webroot" { } ''
    cp -r ${./www} $out
  '';
  serve = mkServe "erowiki-net";
}
