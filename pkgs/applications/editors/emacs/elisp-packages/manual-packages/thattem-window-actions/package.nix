{
  # Basic
  lib,
  melpaBuild,
  fetchFromGitHub,
  # Dependencies
  cond-let,
  thattem-mode-line,
}:

melpaBuild {

  pname = "thattem-window-actions";
  version = "0-unstable-2026-11-28";

  src = fetchFromGitHub {
    owner = "thattemperature";
    repo = "thattem-window-actions";
    rev = "16c64b08a901f8c3722598cb813b90a06c866194";
    hash = "sha256-PxHsC1MCl2/JJFrjKcyKS/+C9G3lV/QnV7ELspP2zyo=";
  };

  packageRequires = [
    cond-let
    thattem-mode-line
  ];

  meta = {
    description = "Emacs utility for window manipulation actions";
    homepage = "https://github.com/thattemperature/thattem-window-actions";
    license = lib.licenses.gpl3;
    maintainers = with lib.maintainers; [
      thattemperature
    ];
  };

}
