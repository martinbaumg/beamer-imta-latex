.PHONY: all clean

all: exemple/demo.pdf exemple/variantes.pdf modele/presentation.pdf

exemple/demo.pdf: exemple/demo.tex theme/*
	cd exemple && latexmk -interaction=nonstopmode -halt-on-error demo.tex

exemple/variantes.pdf: exemple/variantes.tex theme/*
	cd exemple && latexmk -interaction=nonstopmode -halt-on-error variantes.tex

modele/presentation.pdf: modele/presentation.tex theme/*
	cd modele && latexmk -interaction=nonstopmode -halt-on-error presentation.tex

clean:
	cd exemple && latexmk -c
	cd modele && latexmk -c
