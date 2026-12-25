# Testing

The suite starts nothing: the library has no process, and nearly every module is `async: true`. The two that set the Gettext backend are not.

- `test/mishka_slug/compat/` holds the cases of other slug libraries, with `MishkaSlug.CompatCase`: what they answer, what we answer, and why
  when the two differ.
- `test/mishka_slug/properties/` runs any text and any options from `MishkaSlug.SlugGen`.
- `MishkaSlug.Test.Blog` is an Ash domain in memory (ETS), shaped like a blog, for the change.
- The examples of `usage-rules.md` are run as tests, so a changed answer fails there too.

- How a test waits, stays async and is proved: the `mishka-code-design` skill, `references/testing.md`, and `docs/principles/testing.md`.
- `async: true` by default. A test is `async: false` only when it changes something every test sees, and the reason is written at
  the top of the module.
- No network: outside calls go through a stub or a stand-in; live tests are tagged and excluded without their key.
- A mix task, when we ship one, is tested with `Igniter.Test`, including that a second run changes nothing.

## A feature comes with the tests that help build on it

A test here is not a check of one output after the fact. What a project writes against this library is a list of options
or a script resolver, and a call of `MishkaSlug.slugify/2` tests both, so there is no kit. A larger thing would get a case in `lib/` with
one `use` line, as `use MishkaPay.ProviderCase` does.

- A public function is tested by what it answers for a good input, a wrong one and none, not by its inner calls.
- A macro or a DSL is tested in a module the test defines: what it makes, and the error a person sees when they write it wrong.
- An error is asserted by its kind and fields, never by its whole text.
- An optional dependency is tested both ways where it can be: with it, and without it.

## Speed

Run `mix test --slowest 10` on what the change touched. A test over about one second is investigated before the commit: a sleep,
a real call, `async: false` without need, a compile in the test. What made it slow, if it can come back, becomes a `FRICTION.md` row
and then a check.
