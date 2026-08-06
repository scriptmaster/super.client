#pragma once

#include <SDL3/SDL.h>

#include "Models/AppState.h"
#include "Views/MenuView.h"
#include "Views/SplashView.h"

namespace Sheriff::SuperClient::Controllers {

class AppController {
 public:
  explicit AppController(SDL_Window* window, SDL_Renderer* renderer);

  bool Initialize();
  void Run();
  void Shutdown();

 private:
  void HandleEvent(const SDL_Event& event);
  void Update(float delta_seconds);
  void Render();

  SDL_Window* window_ = nullptr;
  SDL_Renderer* renderer_ = nullptr;
  Models::AppState state_;
  Views::SplashView splash_view_;
  Views::MenuView menu_view_;
};

}  // namespace Sheriff::SuperClient::Controllers
