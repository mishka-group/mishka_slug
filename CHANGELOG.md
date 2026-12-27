# Changelog for MishkaSlug 0.0.6

- The optional Ash needs 3.43.0 or newer, with its safety fixes

# Changelog for MishkaSlug 0.0.5

- Every requirement in `mix.exs` names the newest Hex release, and the lock is on them: `ash` 3.42.0, `guarded_struct` 0.1.12, `gettext` 1.1.0, `ex_dna` 1.6.0 (dev and test), `spark` 2.7.12, `yaml_elixir` 2.13.1 and `decimal` 3.2.1
- The lock leaves `mint` 1.11.0 for 1.12.1, which closes six security advisories (EEF-CVE-2026-134902, -140329, -142018, -143856, -144881 and -144982) that `mix hex.audit` raised through the optional Ash's HTTP client; `mix hex.audit` is clean now
- The optional Ash needs 3.42.0 or newer

# Changelog for MishkaSlug 0.0.4

- Inside Mishka CMS, MishkaSlug needs no Gettext config: with no `:gettext_backend` of its own it translates through `MishkaCmsCore.Gettext` once the site names its catalog with `config :mishka_cms_core, :gettext_backend`, and through `MishkaSlug.Gettext` otherwise (`MishkaSlug.Messages.backend_for/2`). Its own `:gettext_backend` still wins

- The optional Ash needs 3.39.1 or newer: Ash 3.38.1 and older have security advisories (EEF-CVE-2026-135701, EEF-CVE-2026-126333, EEF-CVE-2026-137159); the lock is on the newest Hex releases: `ash` 3.39.1, `ecto` 3.15.0, `gettext` 1.1.0, `igniter` 0.9.0, `yaml_elixir` 2.13.0

# Changelog for MishkaSlug 0.0.3

- `guarded_struct` needs `~> 0.1.10`, and the lock is on the newest Hex releases: `ex_doc` 0.40.5 and `rewrite` 1.3.1 (dev only)

# Changelog for MishkaSlug 0.0.2

- `MishkaSlug.Ash` is an Ash extension that brings `slugify/2` into a resource's actions: `use Ash.Resource, extensions: [MishkaSlug.Ash]`, then `change slugify(:title, into: :slug, language: :language)`. It is the same change as `{MishkaSlug.Change, from: :title, into: :slug, language: :language}`, so code that reads an action's changes, and `MishkaSlug.Change.slug_options/2`, see a `MishkaSlug.Change` either way. It is compiled only when Ash is a dependency
- `MishkaSlug.Change` takes a `:preset`: a name looked up in `config :mishka_slug, :presets`, or `{module, function, args}` that returns the options, so every resource that makes the same kind of slug says it once (`change slugify(:slug, preset: :public)` or `change {MishkaSlug.Change, preset: :public}`). Options given beside it win over the preset's. An unknown name, or a preset that is not a keyword list, is an `init/1` error that names it. `init/1` and `slug_options/2` return the merged options
- `MishkaSlug.Change` takes `unique_suffix: true` (off by default) and `:max_suffix` (default `10`): when the save fails because a unique identity on the slug refused it, the action is saved again as `slug-2`, `slug-3` up to `slug-<max_suffix>`, and returns the first save's error when every one is taken. It runs no query of its own, before or after the save; each try is one more write. A slug that needs a suffix is cut by whole words so the suffix fits `:max_length`. It works for `Ash.create/2` and `Ash.update/2` (an update action needs `require_atomic? false`), not in bulk actions or inside a transaction opened by someone else
- `MishkaSlug.slugify/2` and the change take `:separator` (default `"-"`): what joins the words, in every script, so `"سلام دنیا"` with `"_"` gives `سلام_دنیا`. It is made of the URL-safe `-`, `.`, `_` and `~` only, and its characters are always word breaks, even when `:keep` lists them, so a slug slugs again to itself (`snake_case title` gives `snake_case_title`). A `zwnj: :separator` break gets it, `:max_length` counts it, and `unique_suffix` joins its number with it (`slug_2`)
- `:truncate` is taken as ash_slug's name for `:max_length`, with the same whole-word cut; giving both is an invalid option. `MishkaSlug.Options.validate/1` returns it as `:max_length`, and in the change it wins over the attribute's `max_length` as `:max_length` does
- `lowercase?: false` keeps the case of the letters as typed (`Hello World` gives `Hello-World`); scripts without case are the same either way. With `latin: :ascii` a spelled-out uppercase letter keeps its case (`Æ` gives `Ae`). So an ash_slug line, `change slugify(:title, into: :slug, separator: "_", truncate: 30, lowercase?: false)`, works as it is with `MishkaSlug.Ash`; `ignore` is not taken, `:keep` does that job
- A Common combining mark (Vedic `U+1CF7`) after a letter that `:locales` drops is dropped with it. `"\u{CF5D}\u{1CF7}"` with `locales: ["fa"]` gave a slug of the mark alone, which slugged again to `{:error, :empty}`; it now gives `{:error, :no_allowed_script}`, and no word of a slug starts with a mark

# Changelog for MishkaSlug 0.0.1

- Initial version: [mishka.tools/cms](https://mishka.tools/cms)
