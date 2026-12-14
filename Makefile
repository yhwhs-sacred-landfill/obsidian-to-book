PANDOC   := pandoc
OPEN     ?= xdg-open
DEFAULTS := defaults.yaml
TEMPLATE := template.tex
META     := meta.yaml
TOC      := toc.txt
BOOKDIR  := book
MDDIR    := $(BOOKDIR)/md
IMGDIR   := $(BOOKDIR)/img

PDF := book.pdf
TEX := book.tex

# Read toc.txt:
# - ignore blank lines
# - ignore lines starting with #
# - prepend book/md/
BOOK_PARTS := $(shell awk 'NF && $$1 !~ /^#/ { print "$(MDDIR)/" $$0 }' $(TOC))
SETUP := $(DEFAULTS) $(TEMPLATE) $(META) fonts.tex images.tex images.lua
PREVIEW_PDF := $(if $(wildcard $(BOOKDIR)),$(PDF),example.pdf)

.PHONY: all pdf open-pdf tex clean distclean rebuild view check vars parts
.DELETE_ON_ERROR:

all: $(PREVIEW_PDF)

pdf: $(PREVIEW_PDF)
	$(OPEN) "$<"

view open-pdf: pdf

tex: $(TEX)

parts:
	@printf '%s\n' $(BOOK_PARTS)

$(PDF): $(wildcard $(IMGDIR)/*)
$(TEX) $(PDF): $(TOC) $(BOOK_PARTS) $(SETUP)
	$(PANDOC) \
		--defaults=$(DEFAULTS) \
		--metadata-file=$(META) \
		$(BOOK_PARTS) \
		-o "$@"

example.pdf: README.md $(SETUP)
	$(PANDOC) \
		--defaults=$(DEFAULTS) \
		--metadata-file=$(META) \
		--metadata='title=Obsidian to Book' --metadata='author=' \
		"$<" -o "$@"

rebuild: clean all

clean:
	rm -f $(PDF) $(TEX) example.pdf

distclean: clean
	rm -rf $(BOOKDIR)

check:
	command -v $(PANDOC) >/dev/null
	test -f $(META)
	test -f $(TOC)
	test -f $(DEFAULTS)
	test -f $(TEMPLATE)
	test -d $(MDDIR)
	test -d $(IMGDIR)

vars:
	@echo PANDOC=$(PANDOC)
	@echo DEFAULTS=$(DEFAULTS)
	@echo TEMPLATE=$(TEMPLATE)
	@echo META=$(META)
	@echo TOC=$(TOC)
	@echo BOOKDIR=$(BOOKDIR)
	@echo MDDIR=$(MDDIR)
	@echo IMGDIR=$(IMGDIR)
	@echo PDF=$(PDF)
	@echo TEX=$(TEX)
	@echo BOOK_PARTS=$(BOOK_PARTS)


.PHONY: db
db: ; @cat -- README.md
