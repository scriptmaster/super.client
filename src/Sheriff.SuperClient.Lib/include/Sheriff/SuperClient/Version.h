#pragma once

#include <string_view>

namespace Sheriff::SuperClient {

constexpr std::string_view kProductName = "Sheriff.SuperClient";
constexpr std::string_view kVersion = "0.1.0";

std::string_view GetVersionString();

}  // namespace Sheriff::SuperClient
