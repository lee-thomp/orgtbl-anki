# Included from a deck repository's Makefile to export Org tables and compile
# the shared Anki module. Package targets belong to the deck repository.
anki_common_dir := $(dir $(lastword $(MAKEFILE_LIST)))
PYTHON ?= python3
HY2PY ?= hy2py
source_root ?= .

build/%.tsv: $(source_root)/%.orgtbl $(anki_common_dir)org-table-anki.el
	mkdir -p "$$(dirname -- "$@")"
	emacs -Q --batch --load "$(anki_common_dir)org-table-anki.el" \
	  --eval "(anki-table-export-tsv \"$<\" \"$@\")"

# Hy 1.3.1's file runner fails with Python 3.12.3; hy2py avoids that path.
build/anki_common.py: $(anki_common_dir)anki_common.hy
	mkdir -p $(@D)
	$(HY2PY) --output "$@" "$<"
