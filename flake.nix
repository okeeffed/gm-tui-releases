{
  description = "gm-tui, a terminal UI for Grease Monkeys CI";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      # Each release rewrites release.json.
      release = builtins.fromJSON (builtins.readFile ./release.json);
      hosts = {
        x86_64-linux = "linux-x64";
        aarch64-linux = "linux-arm64";
        aarch64-darwin = "darwin-arm64";
      };
    in
    {
      packages = builtins.mapAttrs (
        system: host:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          file = "gm-tui-blood-${host}.tar.xz";
        in
        {
          default = pkgs.stdenvNoCC.mkDerivation {
            pname = "gm-tui";
            inherit (release) version;
            src = pkgs.fetchurl {
              url = "https://github.com/okeeffed/gm-tui-releases/releases/download/v${release.version}/${file}";
              sha256 = release.sha256.${file};
            };
            sourceRoot = ".";
            # Stripping or patching would break the Mac binary's signature.
            dontFixup = true;
            installPhase = "install -Dm755 gm-tui $out/bin/gm-tui";
            meta.mainProgram = "gm-tui";
          };
        }
      ) hosts;
    };
}
