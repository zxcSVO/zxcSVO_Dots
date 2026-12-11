if status is-interactive
    set -g fish_greeting ""
    set -g tide_pwd_color_dirs 343f44
    set -g tide_pwd_color_anchors 343f44
    set -g tide_pwd_color_truncated_dirs 343f44
    export PATH="$PATH:$HOME/zxcsvoDots/scripts"
    alias ls='lsd'
    alias vim='nvim'
    alias pacman='sudo pacman'
    alias cls='clear'
end
