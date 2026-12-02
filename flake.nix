{
  description = "PDF viewer and editor";

  # The binary cache that the CI fills: nix run and nix develop download what it already built.
  nixConfig = {
    extra-substituters = ["https://cache.froment.software"];
    extra-trusted-public-keys = ["homelab-cache-1:ZaUHSv8slKsAKc9kd0AGI8p1HUjUumfho7ShgUVlnUg="];
  };

  inputs = {
    # The toolkit, at the submodule's commit: a flake fetched from GitHub is a tarball without submodules
    # (gui_toolkit docs/toolbox.md, "The flake's toolkit"; feuilletool check holds the two equal). Keeping it as
    # a flake lets us reuse its prebuilt `odin` and `native` (libgt_native.a) derivations directly from
    # https://cache.froment.software.
    gui_toolkit = {
      url = "github:sachahjkl/gui_toolkit/a35b7fe0a0df9eba2489127500ade45b36335122";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixpkgs.url = "https://flakehub.com/f/NixOS/nixpkgs/0.2605";
    git-hooks = {
      url = "https://flakehub.com/f/cachix/git-hooks.nix/0.1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    git-hooks,
    gui_toolkit,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    inherit (pkgs) lib;

    inherit (gui_toolkit.packages.${system}) odin;
    gtNative = gui_toolkit.packages.${system}.native;

    runtime = with pkgs; [
      vulkan-loader
      mesa
      libxkbcommon
      wayland
      libx11
      libxcb
      libxcb-cursor
      fontconfig
      freetype
      dbus
      curl # (gt:http opens libcurl at run time)
    ];

    # APP_VERSION of src/main.odin
    version = let
      line = lib.findFirst (lib.hasPrefix "APP_VERSION ::") "" (lib.splitString "\n" (builtins.readFile ./src/main.odin));
    in
      builtins.head (builtins.match ''APP_VERSION +:: "([^"]+)".*'' line);

    # feuille, built from this tree as a release is: feuilletool build release.
    feuille = pkgs.stdenv.mkDerivation {
      pname = "feuille";
      inherit version;
      src = lib.fileset.toSource {
        root = ./.;
        fileset = lib.fileset.difference ./. (lib.fileset.unions [(lib.fileset.maybeMissing ./build) (lib.fileset.maybeMissing ./ext/gui_toolkit)]);
      };
      # (the toolkit from its input, where the submodule goes; tk build_native reuses GT_NATIVE_PREBUILT directly)
      postUnpack = ''
        mkdir -p $sourceRoot/ext
        cp -r ${gui_toolkit} $sourceRoot/ext/gui_toolkit
        chmod -R u+w $sourceRoot/ext/gui_toolkit
      '';

      GT_NATIVE_PREBUILT = gtNative;

      nativeBuildInputs = [odin pkgs.clang pkgs.lld pkgs.autoPatchelfHook pkgs.copyDesktopItems];
      buildInputs = [pkgs.fontconfig pkgs.freetype pkgs.stdenv.cc.cc.lib];
      # what it opens with dlopen goes in its RUNPATH; the Vulkan driver is the system's
      runtimeDependencies = runtime;
      # Odin links a foreign library as -l:<absolute path> with -L/, which the purity check of the linker wrapper drops
      NIX_ENFORCE_PURITY = 0;

      buildPhase = ''
        runHook preBuild
        mkdir -p build
        odin run tools/feuilletool -collection:gt=ext/gui_toolkit/src -out:build/feuilletool -- build release
        runHook postBuild
      '';

      desktopItems = [
        (pkgs.makeDesktopItem {
          name = "feuille";
          desktopName = "Feuille";
          genericName = "PDF Reader";
          comment = "PDF viewer and editor";
          exec = "feuille %f";
          icon = "feuille";
          categories = ["Office" "Viewer"];
          mimeTypes = ["application/pdf"];
          keywords = ["pdf" "reader" "pages" "form"];
          startupWMClass = "feuille";
        })
      ];

      installPhase = ''
        runHook preInstall
        install -Dm755 build/feuille $out/bin/feuille
        for size in 16 32 64 128 256; do
          install -Dm644 assets/logo_$size.png "$out/share/icons/hicolor/''${size}x''${size}/apps/feuille.png"
        done
        install -Dm644 -t $out/share/doc/feuille LICENSE README.md CHANGELOG.md THIRD-PARTY-NOTICES
        install -Dm644 ext/gui_toolkit/src/lucide/LICENSE.txt $out/share/doc/feuille/LUCIDE-LICENSE.txt
        runHook postInstall
      '';

      meta = {
        description = "PDF viewer and editor";
        license = lib.licenses.mit;
        platforms = [system];
        mainProgram = "feuille";
      };
    };

    preCommitCheck = git-hooks.lib.${system}.run {
      package = pkgs.prek;
      src = ./.;
      hooks = {
        alejandra.enable = true;
        deadnix.enable = true;
        statix.enable = true;
      };
    };
  in {
    packages.${system} = {
      inherit feuille odin;
      gt-native = gtNative;
      default = feuille;
    };
    apps.${system}.default = {
      type = "app";
      program = "${feuille}/bin/feuille";
    };
    checks.${system} = {
      pre-commit = preCommitCheck;
      inherit feuille;
    };
    formatter.${system} = pkgs.alejandra;

    devShells.${system}.default = pkgs.mkShell {
      packages = [odin] ++ preCommitCheck.enabledPackages;
      buildInputs = [pkgs.fontconfig];
      shellHook =
        preCommitCheck.shellHook
        + ''
          export GT_NATIVE_PREBUILT=${gtNative}
          export LD_LIBRARY_PATH=${lib.makeLibraryPath runtime}
          export XDG_DATA_DIRS="${pkgs.mesa}/share''${XDG_DATA_DIRS:+:$XDG_DATA_DIRS}"
        '';
    };
  };
}
