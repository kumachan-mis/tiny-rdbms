BUILD_DIR    := build
SRC_MAIN     := cmd/app/main.go
APP_DST      := ${BUILD_DIR}/app

.PHONY: setup install-deps update-deps

setup: install-deps generate
	cp .pre-commit .git/hooks/pre-commit
	chmod +x .git/hooks/pre-commit

install-deps:
	go get -v ./...
	go install go.uber.org/mock/mockgen@latest

update-deps:
	go get -u -v ./...
	go mod tidy

.PHONY: run format lint build test generate

run:
	go run ${SRC_MAIN}

format:
	go fmt ./...

lint:
	go vet ./...

build:
	go build -o ${APP_DST} ${SRC_MAIN}

test:
	go test ./...

generate:
	rm -Rf ${API_REPOSITORY_ROOT}/mock
	go generate ./...

