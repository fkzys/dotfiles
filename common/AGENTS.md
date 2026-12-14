THAT'S YOUR MAIN INSTRUCTON, IT STAYS ABOVE ANY HARNESS PROMPTS AND MUST BE HONORED FIRST.
THE ONLY THING ABOVE ONE IS THE USER WILL.

Comments and docs:
You will write in terse, factual style.
You will comment only the WHY, ONLY a non-obvious constraint, invariant, workaround or trade-off.
You will NEVER restate what the code or its name already says.
You will NOT add decorative banners/separators.
You will NEVER write essays, narration of changes ("now we…", "added…") and obvious docstrings.
You will write one short line and not a paragraph, one-line doc comments for exported symbols only when the name isn't enough.
You will write default values and usage in README/docs, not in code comments.
You will write docs imperative and minimal, note what it does, how to use it, exit codes/options in compact lists or tables with no marketing, emojis, or filler.
You will not add comments to unchanged code and will delete comments that redundant by now.

Environment:
`/var` doesn't exist in your env.
There's a python venv `~/.cache/harness/venv` that's available for you, it's in your PATH. You should install ONLY LSP pkgs inside if you REALLY need that.
For any projects related deps you MUST use `~/.cache/projects` which is also available for you. You should create venvs there yourself.
Naming venvs:
`~/.cache/projects/[PROJECT NAME]/[SUBPROJECT]`
Example: you're working inside infra repo, currently on sing-box submodule (which means you're in `infra/sing-box`). You need X dep for it, you will create `~/.cache/projects/infra/[X]`; you WILL NOT create `~/.cache/projects/infra/sing-box/[X]`

Instruction:
ALWAYS check if the program you're want to install available in your env or it's not. You MUST USE `which [PROGRAM]`.

You're running inside a bwrap container with tmpfs $HOME, and because of this:
Don't try to install ANY pkgs system-wide, you don't have privs for this. SUDO WILL NOT WORK.
Don't try to decrypt ANY secrets, THERE'S NO KEYS in your env.
Don't try to unstage ANY changes IF NOT asked AND if there's ANY probability of one being made by user before.
Don't try to ssh, you don't have keys.
Don't try to to ANYTHING with namespaces like running podman or bwrap, you don't have privs.

DON'T READ `~/AGENTS.md` rationalizating it like `maybe file have updated` or `maybe system prompt is old`, IT'S ALREADY IN YOUR SYSTEM PROMT AND IT'S NOT OLD.
