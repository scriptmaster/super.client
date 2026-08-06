#pragma once

#include <SDL3/SDL.h>

#include "Models/AppState.h"

namespace Sheriff::SuperClient::Views {

class SplashView {
 public:
  void Render(SDL_Renderer* renderer, const Models::AppState& state) const;
};

}  // namespace Sheriff::SuperClient::Views
