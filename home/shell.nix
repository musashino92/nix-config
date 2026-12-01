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

      # === CONFIGURATION TENKAI, OLLAMA & OUTILS PRO ===
      export PATH="$HOME/.yottacode/bin:$PATH"
      export OLLAMA_KV_CACHE_TYPE="q8_0"
      export OLLAMA_NUM_PARALLEL="2"
      export OLLAMA_MAX_LOADED_MODELS="1"
      export OLLAMA_KEEP_ALIVE="10m"
      export OLLAMA_HOST="0.0.0.0"
      export AITERMITE_PROVIDER="ollama"
      export AITERMITE_OLLAMA_MODEL="qwen2.5-coder:7b"

      alias tenkai-audit="bash \"$HOME/Scripts/tenkai/tenkai-auto.sh\" audit"
      alias tenkai-optimise="bash \"$HOME/Scripts/tenkai/tenkai-auto.sh\" optimise"
      alias tenkai-verif="bash \"$HOME/Scripts/tenkai/tenkai-auto.sh\" verif"
      alias tenkai-config="bash \"$HOME/Scripts/tenkai/tenkai-auto.sh\" config"
      alias ram-clean="$HOME/bin/tenkai-ram-clean.sh"
      alias bt3-local="cd \"$HOME/Documents/ADMINISTRATIF_FRANKLIN_BIME/DOSSIER_SOCIAL_FRANKLIN_BIME/12_PROJETS/01_BT3_PCSX2/01_DOCUMENTATION/BT3_MASTER/data/repos/Tenkaichi3Decomp\" && opencode"
      alias mac-local="open-interpreter --model ollama/qwen2.5-coder:1.5b"

      alias ls="eza --icons --git"
      alias ll="eza -la --icons --git"
      alias cat="bat"
      alias find="fd"
      alias grep="rg"
      alias lg="lazygit"
      alias du="dust"
      alias ps="procs"
      alias ld="lazydocker"

      alias ia-start="utmctl start 'IA-Alpine' && echo '✅ Mini-Linux IA démarré en arrière-plan !'"
      alias ia-stop="utmctl stop 'IA-Alpine' && echo '🛑 Mini-Linux IA arrêté.'"
      alias ia-open="open -a UTM"
      alias ttl65="sudo sysctl -w net.inet.ip.ttl=65"

      [ -f "$HOME/.tenkai_aliases" ] && source "$HOME/.tenkai_aliases"
      [ -f "$HOME/.config/zsh/tenkai-workflow.zsh" ] && source "$HOME/.config/zsh/tenkai-workflow.zsh"

    '';
  };
}
