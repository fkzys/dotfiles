set -gx EDITOR nvim
set -gx SOPS_AGE_KEY_FILE "$HOME/keys/age/sops-pq.txt"
set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/ssh-agent.socket"
set -gx GIT_RANDOM_TZ_KEYS "$HOME/keys/git-rtz"

set -gx MAKEFLAGS "-j"(nproc)
set -gx CMAKE_BUILD_PARALLEL_LEVEL (nproc)
set -gx NINJAFLAGS "-j"(nproc)
set -gx MESON_BUILD_CORES (nproc)
set -gx DEB_BUILD_OPTIONS "parallel="(nproc)

set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx MANROFFOPT "-c"
