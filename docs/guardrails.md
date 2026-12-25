# Guardrails

The full gate is `mix ci` (it runs in the test env; the steps are the `ci` alias of `mix.exs`). CI on GitHub (`.github/workflows/ci.yml`, see
`.claude/skills/mishka-ci/`) runs fewer of them through the shared Mishka workflow: the audits, the compile, the format and the tests.
Credo, Sobelow, Dialyzer and ExDNA run only in `mix ci`, so run it. No rule a tool holds is repeated in `AGENTS.md`.

One-time per clone: `git config core.hooksPath .githooks`.

| Step | Tool | Catches |
|---|---|---|
| Dangerous git | `.claude/hooks/block-dangerous-git.sh` | push, hard reset, clean, forced branch delete by an agent. It matches text: the rule is what holds |
| Not to be undone | `permissions` in `.claude/settings.json` | a forced push, a lost stash, a Hex release, a read of a `.env` file; a PR merge asks |
| Commit hook | `.githooks/pre-commit` | format and `credo --strict` on staged files |
| Push hook | `.githooks/pre-push` | says how far the branch is behind `master`, and that code changed with no test; it never stops a push |
| Audit | `mix hex.audit`, `mix deps.audit`; in CI also `mix deps.unlock --check-unused` | retired or vulnerable packages, unused locks |
| Audit, daily | `.github/workflows/hex-audit.yml` | an advisory published after the package was locked |
| Compile | `mix compile --warnings-as-errors` | every warning |
| Format | `mix format --check-formatted` | style drift |
| Lint | `mix credo --strict` (with `ex_slop` and `jump_credo_checks`, `.credo.exs`) | bugs, smells, patterns written by habit |
| Security | `mix sobelow --config` (`.sobelow-conf`) | unsafe code and config |
| Types | `mix dialyzer` | wrong shapes |
| Copies | `mix ex_dna --max-clones 0` | copied code |
| Tests | `mix test`; in CI with `--warnings-as-errors` | behaviour |
| Licenses | `reuse lint` (`.github/workflows/reuse.yml`, started by hand) | a file with no SPDX header or entry; one test file that has its header is named too (`TODO.md`) |

**What the first two rows do not hold.** Both match the text of a command, not what it does: a script, an
alias or `git -C <dir> push --force` passes, and an `Edit`
rule does not see a program that writes the file itself, nor a `Read` rule a `grep -r` or a script that prints it. They stop a slip. What must hold whoever runs
it needs branch protection on GitHub. A command that is refused goes to the owner, never to another
spelling. The settings count only in a session started at the root of this repo.

## Project checks

Rules no general tool knows become tests here. A `FRICTION.md` row seen twice becomes one.

| Check | Where | Catches |
|---|---|---|
| The files for agents are true | `test/mishka_slug/agent_files_test.exs` | a hard rule taken out, renamed or renumbered; a page under `docs/` the index cannot reach, an ADR missing from the list or a heading, a number used twice, a link or path to nothing; `AGENTS.md` over 2,600 words, a page of `docs/principles/` over 600 or without its line |
| The examples are true | `test/mishka_slug/usage_rules_test.exs` | an example of `usage-rules.md` that the code answers otherwise |
| The usage rules sync into a project | `mix test --include sync_integration`, by hand; needs the network | rules that `mix usage_rules.sync` cannot read |
| A slug holds for any text | `test/mishka_slug/properties/` | a slug that changes when slugged again, or holds an unsafe character |
| We know where we differ | `test/mishka_slug/compat/`, with `MishkaSlug.CompatCase` | a case of another slug library that we answer otherwise with no reason written down |
| Safety | `test/mishka_slug/safety_test.exs` | an invisible character, a bidi trick or a mixed-script word that gets through |
