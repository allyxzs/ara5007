CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5007-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5007 demo
grafico:
	./bin/ara5007 grafico assets/grafico.svg
serve:
	./bin/ara5007 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5007 demo
	./bin/ara5007 grafico /tmp/ara5007-grafico.svg
	diff assets/grafico.svg /tmp/ara5007-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5007-bin
clean:
	rm -f bin/ara5007-bin
