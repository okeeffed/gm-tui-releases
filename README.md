# gm-tui

Releases of gm-tui, a terminal UI for Grease Monkeys CI. The source is private,
and it only shows you a dashboard that you can sign in to.

It is a preview for Apple silicon Macs on macOS 15 or newer, and for x64 and arm64 Linux with
glibc 2.31 or newer. It is written in [Blood](https://github.com/anomalyco/blood), whose TLS has not been audited.

## Install

Try it, or add it to your Nix profile:

```bash
nix run github:okeeffed/gm-tui-releases
nix profile add github:okeeffed/gm-tui-releases
```

In a flake such as a Home Manager configuration:

```nix
inputs.gm-tui.url = "github:okeeffed/gm-tui-releases";
# and in a module
home.packages = [ gm-tui.packages.${system}.default ];
```

`nix flake update gm-tui` moves to the newest release.

Without Nix, pick `darwin-arm64`, `linux-arm64` or `linux-x64`:

```bash
mkdir -p ~/.local/bin
curl -fsSL https://github.com/okeeffed/gm-tui-releases/releases/latest/download/gm-tui-blood-darwin-arm64.tar.xz |
  tar -xJf - -C ~/.local/bin
```

## Licences

[LICENSES.txt](LICENSES.txt) has the notices of the open source code inside the binaries.
