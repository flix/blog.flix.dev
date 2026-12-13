# The Flix Blog

## Installation Instructions

1. Install `zola`
2. `git clone git@github.com:flix/blog.flix.dev.git`
3. `zola serve`

## Syntax highlighting

Code blocks are highlighted by Zola, using the grammar from
[flix/textmate](https://github.com/flix/textmate) -- the same one flix.dev uses.
It is vendored at `syntaxes/flix.tmLanguage.json` so that a clone builds with
nothing but Zola. To pick up grammar changes, bump `GRAMMAR_COMMIT` in the
`Makefile` and run `make update-grammar`.

The colours come from the theme named in `[markdown.highlighting]`; Zola writes
them to `giallo.css` in the build output on every build, and tabi links it.

Changing the theme is a one-line edit, plus the code block background in
`sass/_custom.scss`, which repeats the theme's own.

## Updating tabi

`themes/tabi` is a plain copy of [welpo/tabi](https://github.com/welpo/tabi) --
currently v5.0.0 -- without its `.github`, `.githooks` and `content`
directories; it is not a submodule. To update, replace the directory with the
same export of a newer tag. The theme is used as it comes, but it has to match
the Zola version: tabi 5 needs Zola 0.23.6 or later.
