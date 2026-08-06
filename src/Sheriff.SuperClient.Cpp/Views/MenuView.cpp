#include "MenuView.h"

#include "Sheriff/SuperClient/Graphics.h"

#include <SDL3/SDL.h>

namespace Sheriff::SuperClient::Views {

void MenuView::Render(SDL_Renderer* renderer, const Models::AppState& state) const {
  const auto bg = kBlackBackground;
  SDL_SetRenderDrawColor(renderer, bg.r, bg.g, bg.b, bg.a);
  SDL_RenderClear(renderer);

  SDL_FRect panel{420.0f, 180.0f, 1080.0f, 720.0f};
  SDL_SetRenderDrawColor(renderer, 18, 18, 18, 255);
  SDL_RenderFillRect(renderer, &panel);

  SDL_SetRenderDrawColor(renderer, 64, 64, 64, 255);
  SDL_RenderRect(renderer, &panel);

  SDL_FRect menu_item{480.0f, 280.0f, 960.0f, 72.0f};
  SDL_SetRenderDrawColor(renderer, 32, 32, 32, 255);
  SDL_RenderFillRect(renderer, &menu_item);
  SDL_SetRenderDrawColor(renderer, 120, 180, 255, 255);
  SDL_RenderRect(renderer, &menu_item);

  SDL_FRect video_stage{480.0f, 400.0f, 960.0f, 420.0f};
  SDL_SetRenderDrawColor(renderer, 8, 8, 8, 255);
  SDL_RenderFillRect(renderer, &video_stage);
  SDL_SetRenderDrawColor(renderer, 48, 48, 48, 255);
  SDL_RenderRect(renderer, &video_stage);

  (void)state;
}

}  // namespace Sheriff::SuperClient::Views
