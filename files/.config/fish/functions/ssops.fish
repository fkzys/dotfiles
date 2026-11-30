function ssops
    set -l keyfile "$HOME/keys/age/dotm-pq.txt"

    set -l user (id -un)
    if test -z "$user"
        return
    end

    set -l runuser_bin (command -v runuser)
    if test -z "$runuser_bin"
        return
    end

    set -l cat_bin (command -v /usr/bin/cat)
    if test -z "$cat_bin"
        return
    end

    set -l key_cmd (/usr/bin/printf '%q ' $runuser_bin -u $user -- $cat_bin -- $keyfile)
    if test $status -ne 0
        return
    end
    set key_cmd (string replace -r ' $' '' -- $key_cmd)

    sudo -v
    or return

    sudo -n "SOPS_AGE_KEY_CMD=$key_cmd" $argv
end
