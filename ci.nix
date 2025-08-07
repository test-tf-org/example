{
  pkgs ? (import ./pinned_nixpkgs.nix).pkgs,
}:

{
  depend_on_everything = pkgs.writeText "ci_results.json" ''
    a thing in ci 2uah23
  '';
}
