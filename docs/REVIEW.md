# Reviewing a change to Mishka Slug

For a person or an agent who reviews. The rules a change follows are in [AGENTS.md](../AGENTS.md).

## Important

Report these first, and hold the change for them:

- **A caller breaks with no warning**: a public function, an option, a DSL word, an error or a generated file that changed
  shape and has no line in `CHANGELOG.md`.
- **An input from outside is trusted**: an atom made from it, a path, a template or HTML built from it, a size with no limit.
- **A failure is taken for a yes**: a check that answers `:ok` when it could not run.
- **A secret or personal data is written down**: in a log, an error, telemetry, or the state of a process, which a crash logs whole.
- **It works only in the CMS**: a name of the CMS, a site or an extension in the code; an optional dependency used where it may be missing.
- **A slug is unsafe**: it holds `/ ? # % \ :`, whitespace or an invisible character, is `.` or `..`, or has a word that mixes scripts.
- **A slug changes when it is slugged again** with the same options: every redirect and lookup leans on that.
- **A default changes a slug that is stored already**: published addresses break.
- **A title with no slug saves `nil` or `""`** in place of an error.
- **The change asks the database before the save**, or fails to compile in a project without Ash.

## How

- Each finding names the file and line, the input that breaks it, and what the caller then sees; a rule of
  `AGENTS.md` or of the `mishka-code-design` skill is named by its number or heading.
- A claim you could not confirm is a question.
- Skip: generated files, copied skills in `.claude/skills/`, what `mix ci` checks, `mix.lock` and `dependency-rules.md`.
- At most five remarks on style, after everything else.
- Nothing important found is a good review: say what you checked.
