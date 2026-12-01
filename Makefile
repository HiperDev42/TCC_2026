
# Nome dos arquivos
PAGES=dist/index.html dist/proposta.html
PDFS=$(patsubst arquivos/%,dist/arquivos/%,$(wildcard arquivos/*.pdf))
OUT=$(PAGES) dist/style.css $(PDFS)
CSS=style.css
META=metadata.yml
TEMPLATE=template.html
BEFORE=includes/before.html

# PDFs publicados, copiados da monografia (rodar localmente antes do commit)
MONOGRAFIA=../monografia

.PHONY: all build open clean rebuild watch pdfs

# Comando principal
all: build

# Gerar HTML a partir do Markdown
build: $(OUT)

# Sumário só na proposta (a página principal é curta)
dist/proposta.html: PANDOC_FLAGS=--toc

dist/%.html: %.md $(TEMPLATE) $(CSS) $(META) $(BEFORE) | dist
	pandoc $< -o $@ --standalone $(PANDOC_FLAGS) --template=$(TEMPLATE) --css=$(CSS) --metadata-file=$(META) --include-before-body=$(BEFORE)

dist/arquivos/%.pdf: arquivos/%.pdf | dist
	mkdir -p dist/arquivos
	cp $< $@

pdfs:
	mkdir -p arquivos
	cp $(MONOGRAFIA)/main.pdf arquivos/monografia.pdf
	cp $(MONOGRAFIA)/poster/poster.pdf arquivos/poster.pdf
	cp $(MONOGRAFIA)/apresentacao/apresentacao.pdf arquivos/apresentacao.pdf

dist/%.css: %.css | dist
	cp $< $@

dist:
	mkdir -p $@

# Visualizar (abre no navegador padrão - Linux)
open: build
	xdg-open dist/index.html

# Limpar arquivos gerados
clean:
	rm -rf dist

# Rebuild completo
rebuild: clean build

# Watch (recompila automaticamente ao salvar)
watch:
	while inotifywait -e close_write index.md proposta.md $(CSS) $(META) $(TEMPLATE); do make build; done

