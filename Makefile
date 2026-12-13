# The Flix grammar and the Flixify Dark colour theme Zola highlights code blocks
# with are vendored under syntaxes/, so a clone builds with nothing but Zola --
# no make, no shell, no network, which matters on Windows, where make is not
# something the OS ships.
#
# To pick up changes to either, bump its SHA below and run `make update-grammar`
# or `make update-theme`. The refreshed file lands in the working tree, where a
# partial or wrong download shows up as a diff before it can be committed.
#
# Both files differ from upstream by local changes, which colour types and
# effects. The grammar gains the `known_types` and `effects` rules (and the
# includes of them in `all_patterns`), loses the `constant.language` rules for
# enum cases (`Nil`, `Some`, `None`, `Ok`, `Err` and the comparisons), and no
# longer scopes either side of a qualified call such as `Env.getArgs`; the theme
# gains the `entity.name.type.effect` rule. Updating undoes all of it, so the
# same diff shows it going; make the changes again before committing.
GRAMMAR_COMMIT := f4d05bbfcd34342f76bcf135f7ae58ab7cd2dd58
GRAMMAR := syntaxes/flix.tmLanguage.json
THEME_COMMIT := 5c534b1b9a9ec7831b750c9dda8b56a073745117
THEME := syntaxes/flixify-dark.json

.PHONY: build-site serve update-grammar update-theme

build-site:
	zola build

serve:
	zola serve

# -f turns a 404 into a failure rather than a file full of HTML; --create-dirs
# saves a `mkdir -p`, which cmd.exe does not have.
update-grammar:
	curl -sSfL --create-dirs -o $(GRAMMAR) \
	  https://raw.githubusercontent.com/flix/textmate/$(GRAMMAR_COMMIT)/syntaxes/flix.tmLanguage.json

update-theme:
	curl -sSfL --create-dirs -o $(THEME) \
	  https://raw.githubusercontent.com/flix/flixify-dark/$(THEME_COMMIT)/themes/flixify-dark.json
