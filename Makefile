CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4623-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4623 demo
grafico:
	./bin/ara4623 grafico assets/grafico.svg
serve:
	./bin/ara4623 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4623 demo
	./bin/ara4623 grafico /tmp/ara4623-grafico.svg
	diff assets/grafico.svg /tmp/ara4623-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4623-bin
clean:
	rm -f bin/ara4623-bin
