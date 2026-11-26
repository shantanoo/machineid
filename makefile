BIN_DIR ?= bin
BINARY_NAME ?= machineid
SRC = ./cmd/machineid/main.go

.PHONY: default all build build-all build-local clean test \
	linux linux-amd64 linux-arm64 build-linux build-linux-amd64 build-linux-arm64 \
	windows windows-amd64 windows-arm64 build-windows build-windows-amd64 build-windows-arm64 \
	darwin darwin-amd64 darwin-arm64 build-darwin build-darwin-amd64 build-darwin-arm64 \
	freebsd freebsd-amd64 freebsd-arm64 build-freebsd build-freebsd-amd64 build-freebsd-arm64

default: build

all: build

build: clean build-all build-local

build-local:
	@mkdir -p $(BIN_DIR)
	@go build -o $(BINARY_NAME) $(SRC)

build-all: linux windows darwin freebsd

# Linux
linux: linux-amd64 linux-arm64
build-linux: linux

linux-amd64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o $(BIN_DIR)/$(BINARY_NAME)-linux-amd64 $(SRC)
build-linux-amd64: linux-amd64

linux-arm64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -o $(BIN_DIR)/$(BINARY_NAME)-linux-arm64 $(SRC)
build-linux-arm64: linux-arm64

# Windows
windows: windows-amd64 windows-arm64
build-windows: windows

windows-amd64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=windows GOARCH=amd64 go build -o $(BIN_DIR)/$(BINARY_NAME)-windows-amd64.exe $(SRC)
build-windows-amd64: windows-amd64

windows-arm64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=windows GOARCH=arm64 go build -o $(BIN_DIR)/$(BINARY_NAME)-windows-arm64.exe $(SRC)
build-windows-arm64: windows-arm64

# Darwin (macOS)
darwin: darwin-amd64 darwin-arm64
build-darwin: darwin

darwin-amd64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=darwin GOARCH=amd64 go build -o $(BIN_DIR)/$(BINARY_NAME)-darwin-amd64 $(SRC)
build-darwin-amd64: darwin-amd64

darwin-arm64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 go build -o $(BIN_DIR)/$(BINARY_NAME)-darwin-arm64 $(SRC)
build-darwin-arm64: darwin-arm64

# FreeBSD
freebsd: freebsd-amd64 freebsd-arm64
build-freebsd: freebsd

freebsd-amd64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=freebsd GOARCH=amd64 go build -o $(BIN_DIR)/$(BINARY_NAME)-freebsd-amd64 $(SRC)
build-freebsd-amd64: freebsd-amd64

freebsd-arm64:
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=freebsd GOARCH=arm64 go build -o $(BIN_DIR)/$(BINARY_NAME)-freebsd-arm64 $(SRC)
build-freebsd-arm64: freebsd-arm64

clean:
	@rm -rf ./$(BINARY_NAME) $(BIN_DIR)

test:
	go test ./...
