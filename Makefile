CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4866-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4866 demo
grafico:
	./bin/ara4866 grafico assets/grafico.svg
serve:
	./bin/ara4866 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4866 demo
	./bin/ara4866 grafico /tmp/ara4866-grafico.svg
	diff assets/grafico.svg /tmp/ara4866-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4866-bin
clean:
	rm -f bin/ara4866-bin
