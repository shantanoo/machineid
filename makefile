BIN_DIR ?= bin
BINARY_NAME ?= machineid
SRC = ./cmd/machineid/main.go

GOPATH ?= $(shell go env GOPATH)
GOBIN ?= $(shell go env GOBIN)
ifeq ($(strip $(GOBIN)),)
GOBIN := $(GOPATH)/bin
endif
GARBLE ?= $(GOBIN)/garble
GARBLE_VER ?= v0.18.0
GARBLE_FLAGS ?= -literals -tiny
GARBLE_BINARY_NAME ?= $(BINARY_NAME)-garble

.PHONY: default all build build-all build-local clean clean-garble test \
	linux linux-amd64 linux-arm64 build-linux build-linux-amd64 build-linux-arm64 \
	windows windows-amd64 windows-arm64 build-windows build-windows-amd64 build-windows-arm64 \
	darwin darwin-amd64 darwin-arm64 build-darwin build-darwin-amd64 build-darwin-arm64 \
	freebsd freebsd-amd64 freebsd-arm64 build-freebsd build-freebsd-amd64 build-freebsd-arm64 \
	install-garble garble build-garble garble-all build-garble-all garble-local build-garble-local \
	garble-linux garble-linux-amd64 garble-linux-arm64 build-garble-linux build-garble-linux-amd64 build-garble-linux-arm64 \
	garble-windows garble-windows-amd64 garble-windows-arm64 build-garble-windows build-garble-windows-amd64 build-garble-windows-arm64 \
	garble-darwin garble-darwin-amd64 garble-darwin-arm64 build-garble-darwin build-garble-darwin-amd64 build-garble-darwin-arm64 \
	garble-freebsd garble-freebsd-amd64 garble-freebsd-arm64 build-garble-freebsd build-garble-freebsd-amd64 build-garble-freebsd-arm64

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

# Garble (https://github.com/burrowers/garble)
# Install the pinned garble version if it is missing.
install-garble:
	@if [ ! -x "$(GARBLE)" ] || ! $(GARBLE) version 2>/dev/null | grep -q "$(GARBLE_VER)"; then \
		echo "installing mvdan.cc/garble@$(GARBLE_VER) into $(GOBIN)"; \
		GOBIN=$(GOBIN) go install mvdan.cc/garble@$(GARBLE_VER); \
	fi

garble: garble-all garble-local
build-garble: garble

garble-local: install-garble
	@mkdir -p $(BIN_DIR)
	@$(GARBLE) $(GARBLE_FLAGS) build -o $(GARBLE_BINARY_NAME) $(SRC)
build-garble-local: garble-local

garble-all: garble-linux garble-windows garble-darwin garble-freebsd
build-garble-all: garble-all

# Garble Linux
garble-linux: garble-linux-amd64 garble-linux-arm64
build-garble-linux: garble-linux

garble-linux-amd64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=linux GOARCH=amd64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-linux-amd64 $(SRC)
build-garble-linux-amd64: garble-linux-amd64

garble-linux-arm64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=linux GOARCH=arm64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-linux-arm64 $(SRC)
build-garble-linux-arm64: garble-linux-arm64

# Garble Windows
garble-windows: garble-windows-amd64 garble-windows-arm64
build-garble-windows: garble-windows

garble-windows-amd64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=windows GOARCH=amd64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-windows-amd64.exe $(SRC)
build-garble-windows-amd64: garble-windows-amd64

garble-windows-arm64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=windows GOARCH=arm64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-windows-arm64.exe $(SRC)
build-garble-windows-arm64: garble-windows-arm64

# Garble Darwin (macOS)
garble-darwin: garble-darwin-amd64 garble-darwin-arm64
build-garble-darwin: garble-darwin

garble-darwin-amd64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=darwin GOARCH=amd64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-darwin-amd64 $(SRC)
build-garble-darwin-amd64: garble-darwin-amd64

garble-darwin-arm64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=darwin GOARCH=arm64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-darwin-arm64 $(SRC)
build-garble-darwin-arm64: garble-darwin-arm64

# Garble FreeBSD
garble-freebsd: garble-freebsd-amd64 garble-freebsd-arm64
build-garble-freebsd: garble-freebsd

garble-freebsd-amd64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=freebsd GOARCH=amd64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-freebsd-amd64 $(SRC)
build-garble-freebsd-amd64: garble-freebsd-amd64

garble-freebsd-arm64: install-garble
	@mkdir -p $(BIN_DIR)
	CGO_ENABLED=0 GOOS=freebsd GOARCH=arm64 $(GARBLE) $(GARBLE_FLAGS) build -o $(BIN_DIR)/$(GARBLE_BINARY_NAME)-freebsd-arm64 $(SRC)
build-garble-freebsd-arm64: garble-freebsd-arm64

clean:
	@rm -rf ./$(BINARY_NAME) ./$(GARBLE_BINARY_NAME) $(BIN_DIR)

clean-garble:
	@rm -rf ./$(GARBLE_BINARY_NAME) $(BIN_DIR)/$(GARBLE_BINARY_NAME)-*

test:
	go test ./...
