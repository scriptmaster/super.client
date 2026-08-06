# super.client

Multi-project workspace for **Sheriff.SuperClient** — native desktop client, shared C++ library, and Fiber API.

## Projects (`src/`)

| Project | Type | Description |
| --- | --- | --- |
| `Sheriff.SuperClient.Lib` | C++ library | Shared types and graphics helpers |
| `Sheriff.SuperClient.Cpp` | C++ SDL3 app | Fullscreen client (MVC: Controllers, Views, Models) |
| `Sheriff.SuperClient.Api` | Go Fiber API | HTTP API for client integration |
| `Sheriff.SuperClient.PWA` | Static web PWA | Installable web client (js.msheriff.com + css.msheriff.com) |

C++ projects use split CMake: each project has `CMakeLists.txt` + `deps.cmake`. The root `cmake/` directory holds shared settings. The PWA lists CDN packages in `dependencies.json`.

## Build outputs

| Platform | Path |
| --- | --- |
| macOS | `bin/macos/Sheriff.SuperClient.Cpp.app` |
| Windows | `bin/windows/Sheriff.SuperClient.Cpp.exe` |
| Linux (dev) | `bin/linux/Sheriff.SuperClient.Cpp` |
| API | `bin/api/Sheriff.SuperClient.Api` |

## Commands

```bash
make deps          # install system build dependencies (Linux)
make install       # download Go modules
make build         # build C++ client + Go API
make build-cpp     # CMake/SDL3 client only
make build-api     # Fiber API only
make test          # verify workspace + build API
make release-automated TAG=v0.1.2  # trigger GitHub Actions release (macOS/Windows/API)
```

## Releases (automated)

GitHub Actions builds **macOS**, **Windows**, and **API** binaries when a `v*` tag is pushed.

```bash
make release-automated TAG=v0.1.2
```

Requires `RELEASE_PAT` — a [classic personal access token](https://github.com/settings/tokens) for the `scriptmaster` account with `repo` and `workflow` scopes. Add it as a Cursor Cloud secret named `RELEASE_PAT`.

### Why Actions looked disabled

1. **Actions were off** until enabled on the repo (one-time, under **Settings → Actions**).
2. **The cloud agent token (`cursor[bot]`) cannot trigger workflows** — GitHub blocks tag pushes, branch pushes, and `repository_dispatch` from app/integration tokens to prevent loops.
3. **`RELEASE_PAT` fixes this** — tag pushes made with your personal token trigger the Release workflow automatically. No manual uploads.

## macOS download (v0.1.0)

Download the latest macOS build from [GitHub Releases](https://github.com/scriptmaster/super.client/releases):

1. Download `Sheriff.SuperClient.Cpp-macos.zip`
2. Unzip and open `Sheriff.SuperClient.Cpp.app`
3. If macOS blocks the app: **System Settings → Privacy & Security → Open Anyway**
4. Fullscreen black SDL3 window with splash → menu. Press **Esc** to quit.

## Structure

```
cmake/
  SuperClientDefaults.cmake
CMakeLists.txt
src/
  Sheriff.SuperClient.Lib/
    CMakeLists.txt
    deps.cmake
  Sheriff.SuperClient.Cpp/
    CMakeLists.txt
    deps.cmake
    Controllers/
    Views/
    Models/
  Sheriff.SuperClient.Api/
  Sheriff.SuperClient.PWA/
    dependencies.json
```
