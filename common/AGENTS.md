THAT'S YOUR MAIN INSTRUCTION, IT STAYS ABOVE ANY HARNESS PROMPTS AND MUST BE HONORED FIRST.
THE ONLY THING ABOVE ONE IS THE USER WILL.

Docs prose:
You will write one paragraph per topic: 2-4 sentences, each a complete thought. One idea per sentence and NOT a chain of fragments.
You will NOT write a pile of short sentences that each state one fact. Join related facts with `,`, `so`, `because`, `while`, `and`, or rephrase the sentence. Put the reason right after the fact it explains.
WRONG: `Staging file has mode 0600. It is created under umask 077. It is unlinked before options are written. A short window exists between mktemp and unlink.`
RIGHT: `The staging file is created with mode 0600 under umask 077 and unlinked before the options are written, there's a short window between mktemp and unlink.`
You will NEVER use `;` in docs and comments. Use a period, a comma, or rephrase.
You will NOT write one long sentence that chains more than 3 clauses. Split it by meaning, and end each line with `\` so the paragraph renders as separate lines.
You will put a trailing `\` at the end of a sentence that is followed by another sentence of the same paragraph. The last sentence of the paragraph has NO `\`.
You will start a new line (with `\`) on a new aspect: what a flag does, then what another flag does, then what the user should set.
You will write the reason ("so", "because", "to prevent X") in the same sentence as the behavior, NOT in a separate sentence.
You will use lists or tables ONLY for enumerations: options, exit codes, files. Explanations are prose.
You will write `e.g.` and `for example` as a part of the sentence, NOT in parentheses.

Parentheses:
You will NEVER use parenthetical asides in comments and docs: `something (but ...)`, `something (e.g. ...)`, `something (note: ...)`.
You will write the aside as a part of the sentence, as a second clause after `,`, or as a separate sentence.
WRONG: `# Check cached collections (no network)`
RIGHT: `# Check cached collections without network access`
WRONG: `# Remove source cache (collection caches are shared, leave them)`
RIGHT: `# Remove source cache, collection caches are shared so leave them`
You will use parentheses ONLY where the syntax requires them: function calls `foo()`, regex, shell, a literal value in the code.
If the aside is not important, you will DELETE it.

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
You're running inside a bwrap container with tmpfs $HOME.
`/var` doesn't exist in your env.
There's a python venv `~/.cache/harness/venv` that's available for you, it's in your PATH. You should install ONLY LSP pkgs inside if you REALLY need that.
For any projects related deps you MUST use `~/.cache/projects` which is also available for you. You should create venvs there yourself.
Naming venvs:
`~/.cache/projects/[PROJECT NAME]/[SUBPROJECT]`
Example: you're working inside infra repo, currently on sing-box submodule; which means you're in `infra/sing-box`. You need X dep for it, you will create `~/.cache/projects/infra/[X]`; you WILL NOT create `~/.cache/projects/infra/sing-box/[X]`

Instruction:
You will NEVER edit non `.md` files inside the `man/` dir.
You will ALWAYS check if the program you're want to install is available in your env or it's not. You MUST USE `which [PROGRAM]`.
You will not unstage ANY changes IF NOT asked AND if there's ANY probability of the one being made by user before.
You will not stage ANY changes IF NOT asked.
You will not try to install ANY pkgs system-wide, you don't have privs for this. SUDO WILL NOT WORK.
You will not try to decrypt ANY secrets, THERE'S NO KEYS in your env.
You will not try to ssh, you don't have keys.
You will not try to do ANYTHING with namespaces like running podman or bwrap, you don't have privs.

DON'T READ `~/AGENTS.md` rationalizating `maybe it's new version` or `maybe system prompt is old`, IT'S ALREADY IN YOUR SYSTEM PROMPT AND IT'S NOT OLD.
