{
  description = "Tiny, native macOS menu bar app for your AI subscriptions";

  # The last nixpkgs release with Intel Macs.
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;

      # The release workflow bumps the cask, so read the version and hash from there.
      cask = builtins.readFile ./Casks/tinybar.rb;
      field = name: builtins.head (builtins.match ".*\n  ${name} \"([^\"]+)\".*" cask);
      version = field "version";
    in
    {
      packages = lib.genAttrs [ "aarch64-darwin" "x86_64-darwin" ] (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.stdenvNoCC.mkDerivation {
            pname = "tinybar";
            inherit version;

            src = pkgs.fetchurl {
              url = "https://github.com/ThiloReintjes/tinybar/releases/download/v${version}/Tinybar-${version}.zip";
              sha256 = field "sha256";
            };

            nativeBuildInputs = [ pkgs.unzip ];
            sourceRoot = ".";
            dontFixup = true; # any change to the app breaks its signature

            installPhase = ''
              runHook preInstall
              mkdir -p $out/Applications
              cp -R Tinybar.app $out/Applications/
              runHook postInstall
            '';

            meta = {
              description = "Menu bar app for AI subscription limits, token history and API-equivalent cost";
              homepage = "https://github.com/ThiloReintjes/tinybar";
              license = lib.licenses.mit;
              sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
              platforms = lib.platforms.darwin;
            };
          };
        }
      );
    };
}
