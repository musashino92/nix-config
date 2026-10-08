{ pkgs, ... }:
{
  programs.zsh = {
    enable = true;
    shellAliases = {
      ll = "eza -la";
      la = "eza -a";
      ls = "eza";
      cat = "bat";
    };
    initContent = ''
      # PATH pour darwin-rebuild, Nix, et outils locaux
      export PATH="/run/current-system/sw/bin:$HOME/.local/bin:$PATH"

      # Prompt personnalisé
      PS1='%n@%m %~ %# '

      # Fonctions TENKAI (yt, yt-music, ...)
      if [ -f "$HOME/.config/zsh/yt.zsh" ]; then
        source "$HOME/.config/zsh/yt.zsh"
      fi
      if [ -f "$HOME/.config/zsh/yt-music.zsh" ]; then
        source "$HOME/.config/zsh/yt-music.zsh"
      fi
    '';
  };
}
