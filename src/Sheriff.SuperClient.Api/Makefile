.PHONY: mod-download build test

mod-download:
	go mod download

build:
	go build -o ../../bin/api/Sheriff.SuperClient.Api .

test:
	go test ./... -count=1
