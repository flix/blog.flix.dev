# The Flix Blog

## Installation Instructions

1. Install `zola`
2. `git clone --recurse-submodules git@github.com:flix/blog.flix.dev.git`
3. `zola serve`

The theme is a git submodule. In a clone made without `--recurse-submodules`,
or one that predates the submodule, run `git submodule update --init` first.

## Syntax highlighting

Code blocks are highlighted by Zola, using the grammar from
[flix/textmate](https://github.com/flix/textmate) -- the same one flix.dev uses.
It is vendored at `syntaxes/flix.tmLanguage.json` so that a clone builds with
nothing but Zola. To pick up grammar changes, bump `GRAMMAR_COMMIT` in the
`Makefile` and run `make update-grammar`.

The colours come from [Flixify Dark](https://github.com/flix/flixify-dark),
Flix's VS Code theme, vendored at `syntaxes/flixify-dark.json` and pinned the
same way: bump `THEME_COMMIT` in the `Makefile` and run `make update-theme`.
Zola writes the colours to `giallo.css` in the build output on every build, and
tabi links it. Only the token colours come from the theme; the code block
background is tabi's own.

Types are not coloured: the theme has no rule for the scope the grammar gives
them. In VS Code it colours effects through the language server's semantic
tokens, which Zola does not have, so here effects are hardcoded instead. The
vendored grammar has an `effects` rule listing effect names by hand, and the
vendored theme colours its scope, `entity.name.type.effect`, orange. To colour
another effect, add its name to that list.

Neither addition is upstream, so `make update-grammar` and `make update-theme`
remove them: check the diff and put them back before committing.

## Updating tabi

`themes/tabi` is a git submodule of [welpo/tabi](https://github.com/welpo/tabi),
pinned to a release tag -- currently v5.0.0. To update, check out a newer tag
inside it and commit the new pointer:

```
git -C themes/tabi fetch --tags
git -C themes/tabi checkout <tag>
git add themes/tabi
```

The theme is used as it comes, but it has to match the Zola version: tabi 5
needs Zola 0.23.6 or later.
