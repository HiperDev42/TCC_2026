
# Nome dos arquivos
SRC=proposta.md
PDFS=$(patsubst arquivos/%,dist/arquivos/%,$(wildcard arquivos/*.pdf))
OUT=dist/index.html dist/style.css $(PDFS)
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

dist/index.html: $(SRC) $(TEMPLATE) $(CSS) $(META) $(BEFORE) | dist
	pandoc $(SRC) -o $@ --standalone --template=$(TEMPLATE) --css=$(CSS) --metadata-file=$(META) --include-before-body=$(BEFORE)

dist/%.css: %.css | dist
	cp $< $@

dist/arquivos/%.pdf: arquivos/%.pdf | dist
	mkdir -p dist/arquivos
	cp $< $@

pdfs:
	mkdir -p arquivos
	cp $(MONOGRAFIA)/main.pdf arquivos/monografia.pdf
	cp $(MONOGRAFIA)/poster/poster.pdf arquivos/poster.pdf
	cp $(MONOGRAFIA)/apresentacao/apresentacao.pdf arquivos/apresentacao.pdf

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
	while inotifywait -e close_write $(SRC) $(CSS) $(META) $(TEMPLATE); do make build; done

