# Sheriff.SuperClient.Cpp — third-party and remote dependencies.

include(FetchContent)

set(SDL_SHARED OFF CACHE BOOL "Build SDL3 as a static library" FORCE)
set(SDL_STATIC ON CACHE BOOL "Build SDL3 as static library" FORCE)
set(SDL_TEST OFF CACHE BOOL "Disable SDL3 tests" FORCE)

FetchContent_Declare(
  SDL3
  GIT_REPOSITORY https://github.com/libsdl-org/SDL.git
  GIT_TAG release-3.2.8
  GIT_SHALLOW TRUE
)

FetchContent_MakeAvailable(SDL3)
