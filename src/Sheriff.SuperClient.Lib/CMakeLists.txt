cmake_minimum_required(VERSION 3.20)

include(${CMAKE_CURRENT_SOURCE_DIR}/deps.cmake)

add_library(Sheriff.SuperClient.Lib STATIC
  src/Version.cpp
  src/Graphics.cpp
)

target_include_directories(Sheriff.SuperClient.Lib
  PUBLIC
    ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_compile_features(Sheriff.SuperClient.Lib PUBLIC cxx_std_20)

add_library(Sheriff::SuperClient::Lib ALIAS Sheriff.SuperClient.Lib)
