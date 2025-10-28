{ lib ? (import <nixpkgs> {}).lib
, buildGoModule ? (import <nixpkgs> {}).buildGoModule
, fetchgit ? (import <nixpkgs> {}).fetchgit
}:

buildGoModule rec {
  pname = "katenary";
  version = "3.0.0";

  src = fetchgit {
    url = "https://repo.katenary.io/Katenary/katenary";
    rev = "releases/${version}";
    hash = "sha256-Z2y+JERzbBk0lmkz6L3y1l2AXM2/DDMCMYX08Y3g2Ew=";
  };

  vendorHash = "sha256-vOlzTIKlkvyGr/ICUNDa7UZGdjl7YmNkhcGE3A0kXL8=";


  ldflags = [
    "-s"
    "-w"
    "-X main.version=${version}"
  ];

  env = {
    CGO_ENABLED = 0;
  };

  doCheck = false;

  meta = with lib; {
    description = "Convert docker and podman compose to a configurable Helm Chart";
    homepage = "https://repo.katenary.io/Katenary/katenary";
    license = licenses.mit;
    maintainers = with maintainers; [ ];
    mainProgram = "katenary";
    platforms = platforms.linux ++ platforms.darwin ++ platforms.freebsd ++ platforms.windows;
  };
}
