{
  lib,
  pkg-config,
  gtk3,
  glib,
  lightdm,
  nodejs_20,
  python3,
  gobject-introspection,
  cairo,
  buildNpmPackage,
}:

buildNpmPackage {
  pname = "nody-greeter";
  version = "1.6.2";
  src = ./.;

  nodejs = nodejs_20;
  npmDepsHash = "sha256-rKgXK9TyC1Rf4TUHTA0OQZ7FS8o2l3fF61H8+dEWC4o=";

  nativeBuildInputs = [
    pkg-config
    gobject-introspection
    python3
  ];

  buildInputs = [
    gtk3
    glib
    cairo
    lightdm
  ];

  meta = with lib; {
    description = "LightDM greeter that allows to create wonderful themes with web technologies";
    homepage = "https://github.com/JezerM/nody-greeter";
    license = licenses.gpl3Only;
    platforms = platforms.all;
  };
}


