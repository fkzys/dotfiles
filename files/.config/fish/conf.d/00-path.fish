if not set -q PNPM_HOME
    set -gx PNPM_HOME "$HOME/.local/share/pnpm"
end

fish_add_path --path "$HOME/.local/bin" "$PNPM_HOME/bin"
