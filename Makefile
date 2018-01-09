DOCUMENT := document
LATEXMK := latexmk -pdf -bibtex -silent

.PHONY: document clean

document:
	@echo "Build document"
	$(LATEXMK) $(DOCUMENT)

clean:
	@ echo 'Clean up'
	$(LATEXMK) -C
	rm -f pdfa.xmpi
	rm -f $(DOCUMENT)-blx.bib
