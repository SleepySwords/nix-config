{
  localEditing ? false,
}:
{
  config,
  inputs,
  lib,
  ...
}:
let
  fish = map (x: "fish/${x}") [
    "config.fish"
    "fish_plugins"
    "nvm.sh"
    "completions"
    "conf.d"
    "functions"
  ];
  zsh = map (x: "zsh/${x}") [
    ".zshrc"
    ".p10k.zsh"
    "zsh/interactive.zsh"
  ];
  configs = [ "nvim" "tmux" "scripts" "kitty" "ghostty" ] ++ fish ++ zsh;
  configMap = c: {
    source =
      if localEditing then
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/stuff/dev/dotfiles/${c}"
      else
        "${inputs.dotfiles}/${c}";
  };
  configFile = lib.genAttrs configs configMap;
in
{
  xdg.configFile = configFile;
}
