
if type -q dircolors
    set -gx LS_COLORS (dircolors -b | string match -r "^LS_COLORS='.*" | string replace -r "^LS_COLORS='(.*)';.*" '$1')
end
