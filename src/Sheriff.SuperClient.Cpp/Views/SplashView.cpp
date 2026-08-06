#include "SplashView.h"

#include "Sheriff/SuperClient/Graphics.h"
#include "Sheriff/SuperClient/Version.h"

#include <SDL3/SDL.h>

namespace Sheriff::SuperClient::Views {

void SplashView::Render(SDL_Renderer* renderer, const Models::AppState& state) const {
  const auto bg = kBlackBackground;
  SDL_SetRenderDrawColor(renderer, bg.r, bg.g, bg.b, bg.a);
  SDL_RenderClear(renderer);

  SDL_FRect logo_rect{540.0f, 260.0f, 840.0f, 180.0f};
  SDL_SetRenderDrawColor(renderer, 28, 28, 28, 255);
  SDL_RenderFillRect(renderer, &logo_rect);

  SDL_FRect accent{540.0f, 260.0f, 12.0f, 180.0f};
  SDL_SetRenderDrawColor(renderer, 120, 180, 255, 255);
  SDL_RenderFillRect(renderer, &accent);

  SDL_FRect progress_bg{540.0f, 500.0f, 840.0f, 8.0f};
  SDL_SetRenderDrawColor(renderer, 40, 40, 40, 255);
  SDL_RenderFillRect(renderer, &progress_bg);

  const float progress = (state.splash_elapsed_seconds < 2.0f)
                             ? (state.splash_elapsed_seconds / 2.0f)
                             : 1.0f;
  SDL_FRect progress_fg{540.0f, 500.0f, 840.0f * progress, 8.0f};
  SDL_SetRenderDrawColor(renderer, 120, 180, 255, 255);
  SDL_RenderFillRect(renderer, &progress_fg);
}

}  // namespace Sheriff::SuperClient::Views
