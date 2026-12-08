{
  pkgs,
  ...
}:
{
  programs.anyrun = {
    enable = true;
    config = {
      plugins = map (name: "${pkgs.anyrun}/lib/lib${name}.so") [
        # TODO: fix all plugins
        "applications"
        "dictionary"
        "kidex"
        "niri_focus"
        "nix_run"
        "randr"
        "rink"
        "shell"
        "stdin"
        "symbols"
        "translate"
        "websearch"
      ];
    };
  };
}
