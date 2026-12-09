.PHONY: all demo clean distclean

all: main.pdf

main.pdf: main.tex preamble.tex
	pdflatex -interaction=nonstopmode main.tex
	-bibtex main
	pdflatex -interaction=nonstopmode main.tex
	pdflatex -interaction=nonstopmode main.tex

demo: layout_demo.pdf

layout_demo.pdf: layout_demo.tex preamble.tex
	pdflatex -interaction=nonstopmode layout_demo.tex
	bibtex layout_demo
	pdflatex -interaction=nonstopmode layout_demo.tex
	pdflatex -interaction=nonstopmode layout_demo.tex

clean:
	rm -f *.aux *.bbl *.blg *.fdb_latexmk *.fls *.lof *.log *.lot *.out *.synctex.gz *.toc

distclean: clean
	rm -f main.pdf
