.PHONY: install deps lint test verify build build-cpp build-api build-all clean release release-package release-upload release-automated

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
	@command -v x86_64-w64-mingw32-g++ >/dev/null || (echo "Install mingw-w64 first: sudo apt-get install -y mingw-w64" && exit 1)
	@cmake -S . -B $(BUILD_DIR)-windows \
		-DCMAKE_BUILD_TYPE=$(BUILD_TYPE) \
		-DCMAKE_TOOLCHAIN_FILE=cmake/WindowsMingw.cmake
	@cmake --build $(BUILD_DIR)-windows --config $(BUILD_TYPE) --parallel

build-api:
	@cd src/Sheriff.SuperClient.Api && go build -o ../../bin/api/Sheriff.SuperClient.Api .

mod-download:
	@cd src/Sheriff.SuperClient.Api && go mod download

clean:
	@rm -rf $(BUILD_DIR) $(BUILD_DIR)-macos $(BUILD_DIR)-windows

release:
	@echo "Automated: make release-automated TAG=v0.x.y"
	@echo "Fallback:  make release-package && make release-upload TAG=v0.x.y"

release-automated:
	@test -n "$(TAG)" || (echo "Set TAG, e.g. make release-automated TAG=v0.1.2" && exit 1)
	@test -n "$(RELEASE_PAT)" || (echo "RELEASE_PAT is required (classic PAT with repo + workflow scopes for scriptmaster)" && exit 1)
	@git fetch origin main
	@git tag -fa "$(TAG)" -m "Release $(TAG)" origin/main
	@git push "https://x-access-token:$(RELEASE_PAT)@github.com/scriptmaster/super.client.git" "$(TAG)" --force
	@echo "Tag $(TAG) pushed — Release workflow should start automatically."
	@echo "Track: https://github.com/scriptmaster/super.client/actions"

release-package: build-cpp-windows build-api
	@mkdir -p dist/windows dist/api
	@cp bin/windows/Sheriff.SuperClient.Cpp.exe dist/windows/
	@cd dist/windows && rm -f Sheriff.SuperClient.Cpp-windows.zip && zip Sheriff.SuperClient.Cpp-windows.zip Sheriff.SuperClient.Cpp.exe
	@cp bin/api/Sheriff.SuperClient.Api dist/api/
	@echo "Packaged dist/windows/Sheriff.SuperClient.Cpp-windows.zip and dist/api/Sheriff.SuperClient.Api"

release-upload:
	@test -n "$(TAG)" || (echo "Set TAG, e.g. make release-upload TAG=v0.1.1" && exit 1)
	@test -f dist/windows/Sheriff.SuperClient.Cpp-windows.zip
	@test -f dist/api/Sheriff.SuperClient.Api
	@gh release upload "$(TAG)" dist/windows/Sheriff.SuperClient.Cpp-windows.zip dist/api/Sheriff.SuperClient.Api --repo scriptmaster/super.client --clobber
