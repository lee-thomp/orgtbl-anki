# Included from a deck repository's Makefile. The including file supplies
# output, tsvs, source_dirs, and styles. The deck-specific module is deck.hy.
anki_common_dir := $(dir $(lastword $(MAKEFILE_LIST)))
PYTHON ?= python3
HY2PY ?= hy2py

.PHONY: all
all: $(output)

build/%.tsv: %.orgtbl $(anki_common_dir)org-table-anki.el
	mkdir -p "$$(dirname -- "$@")"
	emacs --batch --load "$(anki_common_dir)org-table-anki.el" \
	  --eval "(anki-table-export-tsv \"$<\" \"$@\")"

# Hy 1.3.1's file runner fails with Python 3.12.3; hy2py avoids that path.
build/anki_common.py: $(anki_common_dir)anki_common.hy
	mkdir -p $(@D)
	$(HY2PY) --output "$@" "$<"

build/deck.py: deck.hy
	mkdir -p $(@D)
	$(HY2PY) --output "$@" "$<"

$(output): $(tsvs) $(source_dirs) build/deck.py build/anki_common.py $(styles)
	$(PYTHON) build/deck.py -o "$@" $(tsvs)
