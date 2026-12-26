LATEX ?= tectonic

FIGURES := alternatives assignment cell decision examples failures pairs process spatial-graph structure
FIGURE_PDFS := $(foreach figure,$(FIGURES),figures/$(figure)/$(figure).pdf)

FONT_FILES := $(addprefix fonts/liberation-sans/LiberationSans-,Regular.ttf Bold.ttf Italic.ttf BoldItalic.ttf)

.PHONY: all article figures dist clean
.DELETE_ON_ERROR:
.SECONDEXPANSION:

all: article

article: figures
	mkdir -p build
	$(LATEX) -o build article.tex

figures: $(FIGURE_PDFS)

$(FIGURE_PDFS): %.pdf: %.tex figures/font.tex $(FONT_FILES) $$(wildcard $$(@D)/*.png)
	cd "$(@D)" && $(LATEX) -o . "$(notdir $<)"

# Исходник статьи и иллюстрации для Overleaf.
dist: article.tex misisarticle.cls Makefile README.md LICENSE-LPPL | figures
	mkdir -p dist
	python3 -m zipfile -c dist/misis-article.zip $^ figures fonts

clean:
	rm -rf build dist
	rm -f *.aux *.log *.out *.toc *.bbl *.blg *.bcf *.run.xml *.xdv *.synctex.gz *.fls *.fdb_latexmk
	rm -f article.pdf $(FIGURE_PDFS)
