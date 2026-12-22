CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3877-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3877 demo
grafico:
	./bin/ara3877 grafico assets/grafico.svg
serve:
	./bin/ara3877 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3877 demo
	./bin/ara3877 grafico /tmp/ara3877-grafico.svg
	diff assets/grafico.svg /tmp/ara3877-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3877-bin
clean:
	rm -f bin/ara3877-bin
