set -g fish_history_max_size 10000

if type -q dircolors
    set -gx LS_COLORS (dircolors -b | string replace -r "^LS_COLORS='(.*)';.*" '$1')
end
