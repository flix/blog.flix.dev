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

The colours come from the theme named in `[markdown.highlighting]`; Zola writes
them to `giallo.css` in the build output on every build, and tabi links it.

Changing the theme is a one-line edit. Only the token colours come from it; the
code block background is tabi's own.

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
