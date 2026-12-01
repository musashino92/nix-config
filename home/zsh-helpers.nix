{ ... }:
{
  programs.zsh.initContent = ''
    # Sauvegarde rapide des fonctions TENKAI
    save-yt() {
        local msg="$*"
        [[ -z "$msg" ]] && msg="modif $(date +%Y-%m-%d_%H-%M-%S)"
        cd ~/.config/zsh && git add -A && git commit -m "$msg"
        cd - >/dev/null
        echo "✅ yt.zsh + yt-music.zsh commités : $msg"
    }
  '';
}
