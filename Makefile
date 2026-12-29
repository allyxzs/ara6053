CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6053-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6053 demo
grafico:
	./bin/ara6053 grafico assets/grafico.svg
serve:
	./bin/ara6053 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6053 demo
	./bin/ara6053 grafico /tmp/ara6053-grafico.svg
	diff assets/grafico.svg /tmp/ara6053-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6053-bin
clean:
	rm -f bin/ara6053-bin
