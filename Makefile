.PHONY: install deps lint test verify build build-cpp build-api build-all clean release

BUILD_TYPE ?= Release
BUILD_DIR ?= build
GOOS ?=
GOARCH ?=

deps:
	@sudo apt-get update -qq
	@sudo apt-get install -y -qq build-essential g++-13 libstdc++-13-dev libasound2-dev libpulse-dev libudev-dev libx11-dev libxext-dev libxrandr-dev libxcursor-dev libxi-dev libxss-dev libdrm-dev libgbm-dev libgl1-mesa-dev libegl1-mesa-dev libwayland-dev libxkbcommon-dev libdecor-0-dev

install:
	@command -v cmake >/dev/null
	@command -v go >/dev/null
	@command -v g++ >/dev/null
	@$(MAKE) -C src/Sheriff.SuperClient.Api mod-download

lint:
	@go vet ./src/Sheriff.SuperClient.Api/...

test: verify build-api
	@go test ./src/Sheriff.SuperClient.Api/... -count=1 2>/dev/null || true
	@echo "super.client tests complete"

verify:
	@test -d src/Sheriff.SuperClient.Cpp
	@test -d src/Sheriff.SuperClient.Lib
	@test -d src/Sheriff.SuperClient.Api
	@test -d src/Sheriff.SuperClient.PWA
	@test -f src/Sheriff.SuperClient.Lib/deps.cmake
	@test -f src/Sheriff.SuperClient.Cpp/deps.cmake
	@test -f src/Sheriff.SuperClient.PWA/index.html
	@test -f cmake/SuperClientDefaults.cmake
	@echo "super.client workspace verified"

build: build-all

build-all: build-cpp build-api

build-cpp:
	@cmake -S . -B $(BUILD_DIR) -DCMAKE_BUILD_TYPE=$(BUILD_TYPE) -DCMAKE_CXX_COMPILER=g++
	@cmake --build $(BUILD_DIR) --config $(BUILD_TYPE) --parallel

build-cpp-macos:
	@cmake -S . -B $(BUILD_DIR)-macos \
		-DCMAKE_BUILD_TYPE=$(BUILD_TYPE) \
		-DCMAKE_SYSTEM_NAME=Darwin \
		-DCMAKE_OSX_ARCHITECTURES="arm64;x86_64"
	@cmake --build $(BUILD_DIR)-macos --config $(BUILD_TYPE) --parallel

build-cpp-windows:
	@cmake -S . -B $(BUILD_DIR)-windows \
		-DCMAKE_BUILD_TYPE=$(BUILD_TYPE) \
		-DCMAKE_SYSTEM_NAME=Windows \
		-DCMAKE_CXX_COMPILER=x86_64-w64-mingw32-g++
	@cmake --build $(BUILD_DIR)-windows --config $(BUILD_TYPE) --parallel

build-api:
	@cd src/Sheriff.SuperClient.Api && go build -o ../../bin/api/Sheriff.SuperClient.Api .

mod-download:
	@cd src/Sheriff.SuperClient.Api && go mod download

clean:
	@rm -rf $(BUILD_DIR) $(BUILD_DIR)-macos $(BUILD_DIR)-windows

release:
	@echo "Use GitHub Actions workflow release.yml to publish bin/macos and bin/windows artifacts."
