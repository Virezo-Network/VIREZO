.PHONY: test build vet explorer

test:
	go test ./...

build:
	go build -o bin/virezod ./cmd/virezod

vet:
	go vet ./...

explorer:
	cd explorer && npm install && npm run build
