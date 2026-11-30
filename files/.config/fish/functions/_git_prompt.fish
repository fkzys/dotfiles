function _git_prompt
    set -l ref (git symbolic-ref --short HEAD 2>/dev/null)
    if test -z "$ref"
        set ref (git describe --tags --exact-match 2>/dev/null)
    end
    if test -z "$ref"
        set ref (git rev-parse --short HEAD 2>/dev/null)
    end
    if test -z "$ref"
        return
    end

    set -l dirty 0
    set -l dirty_output (git status --porcelain 2>/dev/null)
    if test (count $dirty_output) -gt 0
        set dirty 1
    end

    set_color --bold blue
    printf '%s' 'git:('
    set_color red
    printf '%s' $ref
    set_color blue
    printf '%s' ')'
    if test $dirty -eq 1
        set_color --bold yellow
        printf '%s' ' ✗'
    end
    set_color normal
    printf '%s' ' '
end
