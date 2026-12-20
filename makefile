.PHONY: hooks
hooks:
	pre-commit install --overwrite --install-hooks --hook-type pre-commit --hook-type post-checkout --hook-type pre-push
	git checkout

# Makefile for LaTeX papers
# Usage:
#   make pdf              # build main.pdf
#   make clean            # remove aux/build artifacts
#   make diff BASE=...    # build diff against git ref/tag/branch (produces diff.pdf)
#   make diff BASE=v1.0 MAIN=paper.tex
#   make pdf VENUE=icml PAPERMODE=anon   # try another venue without editing main.tex
#   make arxiv            # build the arXiv upload
#   make md               # build main.md (blog-friendly Markdown via pandoc)
#   make lw_md            # build main_lw.md (Markdown for the LessWrong editor) + lw_figures/
#
# Requirements:
#   - latexmk
#   - (for diff) latexdiff + latexpand + git
#   - (for arxiv) latexpand
#   - (for check and format) chktex, tex-fmt
#   - (for md) latexpand + pandoc
#   - (for lw_md) latexpand + pandoc + python3 + pdflatex + ghostscript + pdftoppm (poppler)

SHELL := /bin/bash

MAIN ?= main.tex
PDF  := $(patsubst %.tex,%.pdf,$(MAIN))

# Build settings
LATEXMK ?= latexmk
LATEXMK_FLAGS ?= -pdf -interaction=nonstopmode -file-line-error -halt-on-error

# Override the venue or mode set in main.tex, e.g. make pdf VENUE=icml PAPERMODE=anon
VENUE ?=
PAPERMODE ?=
ifneq ($(strip $(VENUE)$(PAPERMODE)),)
LATEXMK_FLAGS += -g -usepretex='$(if $(VENUE),\def\venue{$(VENUE)})$(if $(PAPERMODE),\def\papermode{$(PAPERMODE)})'
endif

# Diff settings
# latexdiff can struggle with some packages; adjust flags if needed.
LATEXDIFF ?= latexdiff
LATEXDIFF_FLAGS ?= --exclude-safecmd="hyperref,hypertarget,urlstyle,csname" \
                   --exclude-textcmd="hyperref,hypertarget"
LATEXPAND ?= latexpand
# latexpand prefixes paths with the \import folder. This undoes that.
FIX_PATHS = sed -E 's\#\{paper_(appendix_)?sections/(assets|figures|tables|prompts)/\#{\2/\#g'
DIFF_DIR ?= .latexdiff
BASE ?= HEAD~1

# Arxiv settings
ARXIV_DIR ?= .arxiv
ARXIV_TAR ?= arxiv.tar.gz

# Markdown (blog post) settings
PANDOC ?= pandoc
MD ?= $(patsubst %.tex,%.md,$(MAIN))
PANDOC_FLAGS ?= -f latex -t gfm --standalone --wrap=none \
                --shift-heading-level-by=1 \
                --template=styles/blog_template.md \
                --citeproc --lua-filter=styles/blog.lua

# LessWrong Markdown settings (see the lw_md target)
LW_MD ?= $(patsubst %.tex,%_lw.md,$(MAIN))
LW_FIG_DIR ?= lw_figures
# URL the PNGs in LW_FIG_DIR are served from, because LessWrong needs hosted images.
# A public GitHub repo works, e.g.
#   https://raw.githubusercontent.com/<user>/<repo>/main/lw_figures
# A changed figure gets a new file name, so copy LW_FIG_DIR/*.png there and push
# before pasting the post (lw_md warns about any image it can't find online).
# Empty = relative paths, for previewing locally.
LW_IMG_BASE ?=
# Or a file of "<png file name> <url>" lines, for images hosted one by one.
LW_IMG_MAP ?=
LW_FIG_DPI ?= 250
# 1: coloured text stays coloured (as LaTeX maths, since LW Markdown can't colour
# text); 0: plain text, colour only in equations.
LW_COLOUR ?= 1
LW_PANDOC_FLAGS ?= -f latex -t gfm --standalone --wrap=none \
                --template=styles/lw_template.md -M subequation-tags \
                -M link-citations=true -M lw-colour=$(LW_COLOUR) \
                --citeproc --lua-filter=styles/blog.lua --lua-filter=styles/lw.lua

.PHONY: pdf clean diff arxiv md lw_md watch wordcount todos check format help

help:
	@echo "Targets:"
	@echo "  pdf                 Build $(PDF) from $(MAIN)"
	@echo "  watch               Continuously rebuild on file changes"
	@echo "  clean               Remove LaTeX build artifacts"
	@echo "  check               Run ChkTeX linter on all .tex files"
	@echo "  format              Run tex-fmt on all .tex files"
	@echo "  wordcount           Count words in the paper (excl. comments/commands)"
	@echo "  diff BASE=<gitref>  Build diff.pdf comparing BASE vs working tree"
	@echo "  arxiv               Build arxiv-ready .tar.gz (flattened, comments stripped)"
	@echo "  todos               List the drafting marks that are still in the paper"
	@echo "  md                  Build $(MD): blog-friendly Markdown of the whole paper"
	@echo "  lw_md               Build $(LW_MD) (LessWrong Markdown) and the figure PNGs in $(LW_FIG_DIR)/"
	@echo ""
	@echo "Vars:"
	@echo "  MAIN=<file.tex>     Main TeX file (default: main.tex)"
	@echo "  VENUE=<name>        colm, iclr, neurips or icml (default: set in main.tex)"
	@echo "  PAPERMODE=<name>    preprint, anon or final (default: set in main.tex)"
	@echo "  BASE=<gitref>       Git ref for diff (default: HEAD~1)"
	@echo "  DIFF_DIR=<dir>      Temp directory for diff build (default: .latexdiff)"
	@echo "  ARXIV_DIR=<dir>     Temp directory for arxiv build (default: .arxiv)"
	@echo "  LW_IMG_BASE=<url>   URL the $(LW_FIG_DIR)/ PNGs are hosted at, for lw_md (empty: relative paths)"
	@echo "  LW_IMG_MAP=<file>   Or a file of '<png name> <url>' lines, for images hosted one by one"
	@echo "  LW_COLOUR=0         lw_md without coloured text (colour stays in equations)"

pdf:
	@echo "Building $(PDF) from $(MAIN)"
	@rm -f $(PDF) # so that a failed build can't leave an old PDF that looks fine
	$(LATEXMK) $(LATEXMK_FLAGS) $(MAIN)

watch:
	@echo "Watching $(MAIN) for changes (Ctrl+C to stop)"
	$(LATEXMK) $(LATEXMK_FLAGS) -pvc $(MAIN)

wordcount:
	@echo "Word count for $(MAIN) (via texcount):"
	@texcount -inc -total $(MAIN) 2>/dev/null \
		|| echo "texcount not found — install with: sudo tlmgr install texcount"

todos:
	@grep -rnE '\\(todo|placeholder|figplaceholder|citeneeded)|\[CITE|TODO' $(MAIN) paper_sections paper_appendix_sections \
		| grep -vE '0__macros.tex|: *%.*\\(todo|placeholder|figplaceholder|citeneeded)' || echo "None left."

format:
	@echo "Formatting all .tex files with tex-fmt..."
	@find . -name '*.tex' \
		-not -path './.latexdiff/*' \
		-not -path './.arxiv/*' \
		-not -path './old_versions/*' \
		-not -path './styles/*' \
		-exec tex-fmt {} +
	@echo "Done."

check:
	@echo "Running ChkTeX on all .tex files..."
	@find . -name '*.tex' \
		-not -path './.latexdiff/*' \
		-not -path './.arxiv/*' \
		-not -path './old_versions/*' \
		-not -path './styles/*' \
		-exec chktex -q -l .chktexrc --inputfiles=0 {} +

clean:
	@echo "Cleaning LaTeX artifacts for $(MAIN)"
	$(LATEXMK) -C $(MAIN)
	# latexmk -C won't remove some extras in all setups; remove common leftovers:
	rm -rf $(DIFF_DIR) \
		*.synctex.gz *.synctex.gz\(busy\) \
		*.bbl *.blg *.run.xml *.bcf \
		*.nav *.snm *.vrb \
		*.fls *.fdb_latexmk

diff:
	@echo "Building diff for MAIN=$(MAIN) against BASE=$(BASE)"
	@mkdir -p $(DIFF_DIR)

	# Export the full repo at BASE into a temp dir so latexpand can resolve \import paths
	$(eval TMP_BASE := $(shell mktemp -d))
	git archive "$(BASE)" | tar -x -C "$(TMP_BASE)"

	# Flatten both versions with latexpand (handles \import, \input, \include)
	# Then fix up paths that latexpand incorrectly prefixes with the \import directory
	# The second pass expands \input tables inside \import-ed files, so changed numbers show up
	cd "$(TMP_BASE)" && $(LATEXPAND) $(MAIN) | $(FIX_PATHS) > pass1.tex \
		&& $(LATEXPAND) pass1.tex > "$(CURDIR)/$(DIFF_DIR)/base_flat.tex"
	$(LATEXPAND) $(MAIN) | $(FIX_PATHS) > "$(DIFF_DIR)/pass1.tex"
	$(LATEXPAND) "$(DIFF_DIR)/pass1.tex" > "$(DIFF_DIR)/current_flat.tex"

	# Run latexdiff on the flattened files (no --flatten needed)
	$(LATEXDIFF) $(LATEXDIFF_FLAGS) \
		"$(DIFF_DIR)/base_flat.tex" \
		"$(DIFF_DIR)/current_flat.tex" \
		> "$(DIFF_DIR)/diff.tex"

	# Build diff.pdf from the project root so relative paths (styles/, assets/) resolve
	@echo "Compiling diff.pdf"
	$(LATEXMK) $(LATEXMK_FLAGS) -jobname=diff -output-directory=$(DIFF_DIR) "$(DIFF_DIR)/diff.tex"

	# Copy diff.pdf to repo root for convenience
	@cp -f "$(DIFF_DIR)/diff.pdf" ./diff.pdf
	@echo "Wrote ./diff.pdf"

	# Clean up temp dir
	@rm -rf "$(TMP_BASE)"

arxiv:
	@[ -z "$(strip $(VENUE)$(PAPERMODE))" ] || { echo "Set the venue and mode in $(MAIN): arXiv won't see VENUE= or PAPERMODE="; exit 1; }
	@echo "Preparing arXiv submission from $(MAIN)"
	@rm -rf $(ARXIV_DIR)
	@mkdir -p $(ARXIV_DIR)
	$(LATEXMK) $(LATEXMK_FLAGS) $(MAIN)
	# Flatten twice: one pass leaves \input inside an \import-ed file unexpanded, comments and all
	# and it prefixes paths with the \import folder, which FIX_PATHS undoes
	$(LATEXPAND) --empty-comments $(MAIN) \
		| $(FIX_PATHS) \
		> $(ARXIV_DIR)/pass1.tex
	$(LATEXPAND) --empty-comments $(ARXIV_DIR)/pass1.tex > $(ARXIV_DIR)/$(MAIN)
	@rm -f $(ARXIV_DIR)/pass1.tex
	@cp -f $(MAIN:.tex=.bbl) $(ARXIV_DIR)/
	# Copy only the files this build read, instead of whole folders
	@sed -n 's|^INPUT \(\./\)*||p' $(MAIN:.tex=.fls) | sort -u | grep -v '^/' \
		| grep -E '\.(sty|cls|pdf|png|jpe?g|eps|txt)$$' \
		| while read -r f; do mkdir -p "$(ARXIV_DIR)/$$(dirname "$$f")" && cp "$$f" "$(ARXIV_DIR)/$$f"; done
	@echo "Checking that the flattened source compiles..."
	(cd $(ARXIV_DIR) && $(LATEXMK) $(LATEXMK_FLAGS) $(MAIN) && $(LATEXMK) -c $(MAIN))
	@tar -czf $(ARXIV_TAR) -C $(ARXIV_DIR) .
	@echo "Files in $(ARXIV_TAR):"
	@tar -tzf $(ARXIV_TAR)
	@echo ""
	@echo "Check the list above, then upload $(ARXIV_TAR) to https://arxiv.org/submit"
	@echo "Review $(ARXIV_DIR)/ to inspect the flattened source."

# MD_FLATTEN: the whole paper as one LaTeX stream for pandoc (used by md and lw_md).
# Flatten \import/\input so pandoc sees one file, and fix up the paths that
# latexpand prefixes with the \import directory (same as the diff target).
# The conference .sty is dropped because pandoc reads local .sty files for macro
# definitions and loops forever on it; every other package is ignored anyway.
# Pandoc can't parse a tabular nested in a table cell, so single-column stacked
# cells (\begin{tabular}{@{}c@{}}A\\B\end{tabular}) are flattened to "A B".
# Pandoc drops \rlap/\llap and their contents, so they are unwrapped.
# latexpand doesn't fall back to the repo root for an \input inside an \import
# (LaTeX does), so it leaves e.g. \input{figures/tables/...} unexpanded; those
# files are inlined here, before the tabular flattening below sees them.
# Pandoc drops \ContinuedFloat, so it becomes \label{fig:continued-N}, which
# blog.lua reads as "same number as the previous figure". The label goes at the
# end of the figure, because pandoc loses a label that comes before subfigures.
# If the figure has its own label, it is kept as \label{fig:continued-N@<label>}.
# A file that can't be found is an error: latexpand only warns about it, and the
# export would silently miss that section. (Only checked after \begin{document},
# because the preamble may \input files that belong to TeX.)
# Pandoc prints \cmidrule's arguments as text and gives up on a whole table at
# >{\raggedright...} in a column spec or @{} in a \multicolumn spec, so those go.
# Pandoc loses the captions and labels of subtables, so a table made of
# subtables becomes a figure of subfigures (its label still starts "tab:"), with
# the main \caption and \label moved to the end, as pandoc keeps the last one.
# Pandoc splits \author on \and but not the conference style's \And, so the
# byline would run both authors together; \And becomes \and.
# (Each \# below is a literal #: in a make variable a bare # starts a comment.)
MD_FLATTEN = $(LATEXPAND) $(MAIN) \
	| $(FIX_PATHS) \
	| perl -pe 's\#\\input\{([^}]+)\}\#my ($$f) = grep { -f } ($$1, "$$1.tex"); $$f ? do { open my $$fh, "<", $$f; local $$/; <$$fh> } : $$&\#ge' \
	| perl -ne '$$doc = 1 if /\\begin\{document\}/; die "Missing file: $$_" if $$doc && /^[^%]*\\(?:input|include|import)\{/; print' \
	| perl -0pe 's/\\ContinuedFloat\b(.*?)(\\end\{figure\*?\})/my ($$b, $$e, $$own) = ($$1, $$2, ""); my $$i = rindex($$b, "\\end{subfigure}"); $$i = 0 if $$i < 0; my $$t = substr($$b, $$i); $$own = "\@$$1" if $$t =~ s|\\label\{([^}]*)\}||; substr($$b, 0, $$i) . $$t . "\\label{fig:continued-" . ++$$n . "$$own}" . $$e/gse' \
	| sed -E 's/\\cmidrule(\([^)]*\))?\{[^}]*\}//g' \
	| perl -pe 's/>\{(\\[A-Za-z]+\s*)+\}//g; s/(\\multicolumn\{\d+\}\{)\@\{\}([lcr])(\@\{\})?\}/$$1$$2}/g' \
	| perl -0pe 's\#\\begin\{table\}((?:(?!\\end\{table\}).)*?\\begin\{subtable\}.*?)\\end\{table\}\#my ($$b, $$c) = ($$1, ""); $$b =~ s/\{subtable\}/{subfigure}/g; $$b =~ s/^(.*?)(\\caption(\{(?:[^{}]++|(?3))*\})\s*(\\label\{[^}]*\})?)/$$1/s and $$c = $$2; "\\begin{figure}$$b$$c\\end{figure}"\#gse' \
	| sed -E 's/\\usepackage(\[[^]]*\])?\{styles\/[^}]*\}//g' \
	| sed -E 's/\\subref\*?\{/\\ref{subref:/g' \
	| sed -E 's/\\[rl]lap\{/{/g' \
	| perl -pe 's/\\And\b/\\and/g' \
	| perl -0pe 's/\\begin\{tabular\}(?:\[[bct]\])?\{\@\{\}[lcr]\@\{\}\}\s*(.*?)\s*\\end\{tabular\}/(my $$c = $$1) =~ s{\s*\\\\\s*}{ }g; $$c/gse'

md:
	@echo "Building $(MD) from $(MAIN) (latexpand -> pandoc)"
	set -o pipefail; $(MD_FLATTEN) \
		| $(PANDOC) $(PANDOC_FLAGS) -o $(MD) \
		|| { rm -f $(MD); echo "$(MD) was not written: see the error above"; exit 1; }
	@echo "Wrote ./$(MD)"

# LessWrong's Markdown editor shows raw HTML as text, can't size images or put
# them side by side, and needs images hosted at a URL. lw_figures.py renders each
# figure as one PNG laid out as in the paper (in $(LW_FIG_DIR)/, linked from
# LW_IMG_BASE), and lw.lua, after blog.lua, removes the HTML (text colours are
# lost; equation colours stay) and fixes maths, tables, run-in headings and
# internal links. Sections are top-level headings; the title goes in LessWrong's
# title field, so it isn't in the file. Pandoc drops the \quad that indents grouped
# table rows, so it is passed on as LWQUAD for lw.lua. The last step flags anything
# LessWrong would print literally (raw HTML) and references that didn't resolve.
lw_md:
	@echo "Building $(LW_MD) from $(MAIN) (latexpand -> lw_figures.py -> pandoc)"
	set -o pipefail; $(MD_FLATTEN) \
		| perl -pe 's/^(\s*)\\quad\s*/$$1LWQUAD{}/' \
		| python3 styles/lw_figures.py --main $(MAIN) --outdir $(LW_FIG_DIR) \
			--url-base "$(LW_IMG_BASE)" --url-map "$(LW_IMG_MAP)" --dpi $(LW_FIG_DPI) \
		| $(PANDOC) $(LW_PANDOC_FLAGS) -o $(LW_MD)
	@if grep -nE '<(span|div|img|table|p|br)[ >]|<!--|\[\?\?' $(LW_MD); then \
		echo "WARNING: the lines above have raw HTML or unresolved references"; fi
	@echo "Wrote ./$(LW_MD) and $(LW_FIG_DIR)/*.png"
	@echo "Title (for LessWrong's title field): $$(sed -n 's/^\\title{\(.*\)}$$/\1/p' $(MAIN))"
	@[ -n "$(LW_IMG_BASE)$(LW_IMG_MAP)" ] || echo "Note: images use relative paths; upload $(LW_FIG_DIR)/*.png and rerun with LW_IMG_BASE=<url> (or LW_IMG_MAP=<file>)"
	@for u in $$(grep -o '!\[[^]]*\](https\?://[^)]*)' $(LW_MD) | sed 's/.*](\(.*\))/\1/'); do \
		[ "$$(curl -s -o /dev/null -I -w '%{http_code}' "$$u")" = 200 ] \
			|| echo "WARNING: image not online yet (upload $(LW_FIG_DIR)/$${u##*/}): $$u"; \
	done
