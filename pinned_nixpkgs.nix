let
  nixos_24_11_pkgs = (
    builtins.fetchTarball {
      name = "nixos-24.11-release";
      url = "https://github.com/NixOS/nixpkgs/archive/394571358ce82dff7411395829aa6a3aad45b907.tar.gz";
      sha256 = "sha256:1cb6dmpfsz4zyk41b6z07nhrf20c8b6ryb103kc6088c2vm63ycv";
    }
  );
  pkgs = import nixos_24_11_pkgs {
    config = {
      allowUnfree = true;
    };
  };

in
{
  inherit pkgs;
}
