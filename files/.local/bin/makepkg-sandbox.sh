#!/usr/bin/env bash
# Sandboxed makepkg for aurutils (AUR_MAKEPKG) and yay (--makepkg).
set -euo pipefail
_src() { local p; p=$(verify-lib "$1" "$2") && . "$p" || exit 1; }
_src /usr/lib/bwrap-common/bwrap-common.sh /usr/lib/bwrap-common/

BUILD_DIR="$(realpath "$PWD")"

# Dependency management needs sudo, which is unavailable under no_new_privs.
# The caller installs dependencies before makepkg runs; drop those flags and
# use --nodeps unless the caller already passed it.
INNER_ARGS=()
HAS_NODEPS=0
for _a in "$@"; do
    case "$_a" in
        --syncdeps|--rmdeps) ;;
        --nodeps) HAS_NODEPS=1; INNER_ARGS+=("$_a") ;;
        -*)
            if [[ "$_a" != --* && "$_a" == *[sr]* ]]; then
                _stripped="${_a//[sr]/}"
                [[ "$_stripped" != "-" ]] && INNER_ARGS+=("$_stripped")
            else
                INNER_ARGS+=("$_a")
            fi
            ;;
        *) INNER_ARGS+=("$_a") ;;
    esac
done
(( HAS_NODEPS )) || INNER_ARGS+=(-d)

A=()
bwrap_base A
bwrap_lib64 A
bwrap_resolv A
bwrap_runtime_dir A
A+=(--ro-bind /var/lib/pacman /var/lib/pacman
    --ro-bind /var/cache/pacman /var/cache/pacman
    --tmpfs "${HOME}"
    --bind "${BUILD_DIR}" "${BUILD_DIR}")

for _dest in PKGDEST SRCPKGDEST LOGDEST BUILDDIR; do
    if [[ -n "${!_dest:-}" ]]; then
        mkdir -p "${!_dest}"
        A+=(
            --bind "${!_dest}" "${!_dest}"
            --setenv "$_dest" "${!_dest}"
        )
    fi
done

bwrap_env_base A
bwrap_seccomp A default
bwrap_hardened_malloc A default
bwrap_sandbox A yes no

bwrap_exec_bundled
bwrap_exec "${A[@]}" -- /usr/bin/makepkg "${INNER_ARGS[@]}"
