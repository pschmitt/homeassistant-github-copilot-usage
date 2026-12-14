{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/github_copilot_usage/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "github_copilot_usage";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: GitHub Copilot Usage";
    homepage = "https://github.com/pschmitt/homeassistant-github-copilot-usage";
    changelog = "https://github.com/pschmitt/homeassistant-github-copilot-usage/releases";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
