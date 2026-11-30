function fish_prompt
    set -l last_status $status
    if test $last_status -eq 0
        set_color --bold green
    else
        set_color --bold red
    end
    printf '%s' '➜ '
    set_color normal

    if test $last_status -ne 0
        set_color red --bold
        printf '[%d] ' $last_status
        set_color normal
    end

    set_color cyan
    printf '%s' (prompt_pwd --dir-length=1)
    set_color normal
    printf '%s' ' '
    _git_prompt
end
