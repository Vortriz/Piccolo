{
    lib,
    stdenv,
    meson,
    ninja,
    pkg-config,
    blueprint-compiler,
    desktop-file-utils,
    wrapGAppsHook4,
    cargo,
    rustc,
    rustPlatform,
    cairo,
    gdk-pixbuf,
    glib,
    gtk4,
    libadwaita,
    pango,
}:
stdenv.mkDerivation (finalAttrs: {
    pname = "piccolo";
    version = "0.3.4";
    __structuredAttrs = true;

    src = ./.;

    cargoDeps = rustPlatform.importCargoLock {
        lockFile = ./Cargo.lock;
    };

    postPatch = ''
        substituteInPlace src/meson.build \
            --replace-fail "'CARGO_HOME': meson.project_build_root() / 'cargo-home'," ""
    '';

    nativeBuildInputs = [
        meson
        ninja
        pkg-config
        blueprint-compiler
        desktop-file-utils
        wrapGAppsHook4
        cargo
        rustc
        rustPlatform.cargoSetupHook
    ];

    buildInputs = [
        cairo
        gdk-pixbuf
        glib
        gtk4
        libadwaita
        pango
    ];

    meta = {
        description = "A delightful color picker and selector for Linux";
        homepage = "https://github.com/Azakidev/Piccolo";
        changelog = "https://github.com/Azakidev/Piccolo/releases/tag/${finalAttrs.version}";
        license = lib.licenses.mit;
        mainProgram = "piccolo";
    };
})
