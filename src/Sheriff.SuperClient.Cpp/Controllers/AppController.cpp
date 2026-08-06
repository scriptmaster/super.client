#include "AppController.h"

#include "Sheriff/SuperClient/Version.h"

#include <SDL3/SDL.h>

#include <string>

namespace Sheriff::SuperClient::Controllers {

AppController::AppController(SDL_Window* window, SDL_Renderer* renderer)
    : window_(window), renderer_(renderer) {}

bool AppController::Initialize() {
  state_.status_message = std::string(kProductName) + " " + std::string(GetVersionString());
  state_.current_screen = Models::Screen::Splash;
  state_.splash_elapsed_seconds = 0.0f;
  state_.running = true;
  return true;
}

void AppController::HandleEvent(const SDL_Event& event) {
  switch (event.type) {
    case SDL_EVENT_QUIT:
      state_.running = false;
      break;
    case SDL_EVENT_KEY_DOWN:
      if (event.key.key == SDLK_ESCAPE) {
        state_.running = false;
      }
      if (event.key.key == SDLK_RETURN &&
          state_.current_screen == Models::Screen::Splash) {
        state_.current_screen = Models::Screen::Menu;
      }
      break;
    default:
      break;
  }
}

void AppController::Update(float delta_seconds) {
  if (state_.current_screen == Models::Screen::Splash) {
    state_.splash_elapsed_seconds += delta_seconds;
    if (state_.splash_elapsed_seconds >= 2.5f) {
      state_.current_screen = Models::Screen::Menu;
    }
  }
}

void AppController::Render() {
  switch (state_.current_screen) {
    case Models::Screen::Splash:
      splash_view_.Render(renderer_, state_);
      break;
    case Models::Screen::Menu:
      menu_view_.Render(renderer_, state_);
      break;
  }

  SDL_RenderPresent(renderer_);
}

void AppController::Run() {
  Uint64 last_ticks = SDL_GetTicks();

  while (state_.running) {
    SDL_Event event;
    while (SDL_PollEvent(&event)) {
      HandleEvent(event);
    }

    const Uint64 now = SDL_GetTicks();
    const float delta_seconds = static_cast<float>(now - last_ticks) / 1000.0f;
    last_ticks = now;

    Update(delta_seconds);
    Render();
    SDL_Delay(16);
  }
}

void AppController::Shutdown() {}

}  // namespace Sheriff::SuperClient::Controllers
