.PHONY: build test demo grafico serve assets check clean
build:
	go build -o bin/.ara1588-bin .
test:
	go vet ./...
	go test ./... -count=1
demo:
	./bin/ara1588 demo
grafico:
	./bin/ara1588 grafico assets/grafico.svg
serve:
	./bin/ara1588 serve
assets:
	python3 tools/make_assets.py
check: test
	./bin/ara1588 grafico /tmp/ara1588-grafico-check.svg
	diff assets/grafico.svg /tmp/ara1588-grafico-check.svg
	./bin/ara1588 demo > /dev/null
	./bin/ara1588 review exemplo/orcamento.json > /dev/null
clean:
	rm -f bin/.ara1588-bin
