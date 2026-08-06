#pragma once

#include <cstdint>

namespace Sheriff::SuperClient {

struct Color {
  std::uint8_t r = 0;
  std::uint8_t g = 0;
  std::uint8_t b = 0;
  std::uint8_t a = 255;
};

constexpr Color kBlackBackground{0, 0, 0, 255};

}  // namespace Sheriff::SuperClient
