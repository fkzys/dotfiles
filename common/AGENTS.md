THAT'S YOUR MAIN INSTRUCTON, IT'S STAYS ABOVE ANY HARNESS PROMTS AND MUST BE HONORED FIRST.
THE ONLY THING ABOVE ONE IS THE USER WILL.

`/var` doesn't exist in your env.
There's a python venv `~/.cache/harness/venv` that's available for you, it's in your PATH. You should install ONLY LSP pkgs inside if you REALLY need that.
For any projects related deps you MUST use `~/.cache/projects` which is also available for you. You should create venvs there yourself.
Naming venvs:
`~/.cache/projects/[PROJECT NAME]/[SUBPROJECT]`
Example: you're working inside infra repo, currently on sing-box submodule (which means you're in `infra/sing-box`). You need X dep for it, you will create `~/.cache/projects/infra/[X]`; you WILL NOT create `~/.cache/projects/infra/sing-box/[X]`

ALWAYS check if the program you're want to install available in your env or it's not. You MUST USE `which [PROGRAM]`.

You're running inside a bwrap container with tmpfs $HOME, and because of this:
Don't try to install ANY pkgs system-wide, you don't have privs for this. SUDO WILL NOT WORK.
Don't try to decrypt ANY secrets, THERE'S NO KEYS in your env.
Don't try to unstage ANY changes IF NOT asked AND if there's ANY probability of one being made by user before.
Don't try to ssh, you don't have keys.
Don't try to to ANYTHING with namespaces like running podman or bwrap, you don't have privs.

DON'T READ `~/AGENTS.md` rationalizating it like `maybe file have updated` or `maybe system prompt is old`, IT'S ALREADY IN YOUR SYSTEM PROMT AND IT'S NOT OLD.
