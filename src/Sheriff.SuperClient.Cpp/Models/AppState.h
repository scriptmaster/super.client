#pragma once

#include <string>

namespace Sheriff::SuperClient::Models {

enum class Screen {
  Splash,
  Menu,
};

struct AppState {
  Screen current_screen = Screen::Splash;
  bool running = true;
  float splash_elapsed_seconds = 0.0f;
  std::string status_message = "Sheriff.SuperClient";
};

}  // namespace Sheriff::SuperClient::Models
