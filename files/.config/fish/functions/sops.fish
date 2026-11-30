function sops
    set -l tmpdir /tmp
    if set -q XDG_RUNTIME_DIR
        set tmpdir $XDG_RUNTIME_DIR
    end
    set -lx TMPDIR $tmpdir
    command sops $argv
end
