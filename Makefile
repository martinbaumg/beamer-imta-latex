.PHONY: all clean

EXEMPLES := demo variantes blocs schemas

all: $(EXEMPLES:%=exemple/%.pdf) modele/presentation.pdf

exemple/%.pdf: exemple/%.tex theme/*
	cd exemple && latexmk -interaction=nonstopmode -halt-on-error $*.tex

modele/presentation.pdf: modele/presentation.tex theme/*
	cd modele && latexmk -interaction=nonstopmode -halt-on-error presentation.tex

clean:
	cd exemple && latexmk -c
	cd modele && latexmk -c
