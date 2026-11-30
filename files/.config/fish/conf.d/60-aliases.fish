alias ls='eza --color=always'
alias lss='eza --color=always -snew'
alias ll='eza -loga --color=always --git'
alias la='eza -a --color=always'
alias lls='eza -loga -snew --color=always --git'
alias llt='eza -logaT --color=always --level=2'
alias llts='eza -logaT --color=always -snew --level=2'
alias lt='eza -T --color=always --level=2'
alias l.='eza -d .* --color=always'

alias cat='bat --paging=never'
alias catt='bat --plain --paging=never'
alias ccat='bat --paging=never --style=full --color=never --decorations=always'
alias catp='bat'
alias rg='rg --smart-case'

alias vi nvim
alias vim nvim
alias lg lazygit
alias start-hyprland 'exec uwsm start start-hyprland'
alias nomalloc 'bwrap --dev-bind / / --bind /dev/null /etc/ld.so.preload'
alias rclone 'rclone --config "$HOME/keys/rclone/rclone.conf"'
alias restic 'RCLONE_CONFIG="$HOME/keys/rclone/rclone.conf" restic'

alias g git
alias ga 'git add'
alias gc 'git commit'
alias gco 'git checkout'
alias gd 'git diff'
alias gl 'git pull'
alias gp 'git push'
alias gst 'git status'
alias glog 'git log --oneline --graph --decorate'
