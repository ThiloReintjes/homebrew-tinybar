# Homebrew tap for Tinybar

```sh
brew install --cask thiloreintjes/tinybar/tinybar
```

[Tinybar](https://github.com/ThiloReintjes/tinybar) is a tiny, native macOS menu bar app for your AI
subscriptions. The cask here is updated automatically by Tinybar's release workflow.

## Nix

With nix-darwin or home-manager, add this repo as a flake input:

```nix
inputs.tinybar = {
  url = "github:ThiloReintjes/homebrew-tinybar";
  inputs.nixpkgs.follows = "nixpkgs";
};
```

Then add `inputs.tinybar.packages.${pkgs.stdenv.hostPlatform.system}.default` to
`environment.systemPackages` or `home.packages`. The flake reads its version and hash from the cask, so
`nix flake update tinybar` gets the latest release.
