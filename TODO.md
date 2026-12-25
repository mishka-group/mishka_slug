# Known gaps

A gap (something that cannot be done yet, or a proposed decision the code does not follow) has a line here. Delete the
line and every mention of the gap in the commit that fixes it.

- [ ] The shared checks of [my-ai-project-setup](https://github.com/shahryarjb/my-ai-project-setup) (its Credo checks, Credence and the
  usage-rules links) are not here yet;
  then `docs/guardrails.md` gets their rows.
- [ ] `reuse lint` says `test/mishka_slug/languages_test.exs` has no licence, though its header is there.
- [ ] CI does not run Credo, Sobelow, Dialyzer and ExDNA; they are in `mix ci` alone. The REUSE workflow is started by hand.
- [ ] The "Planned" list of `README.md`: a check for slugs that look alike, a byte limit, replacements such as `&` to `and`.
