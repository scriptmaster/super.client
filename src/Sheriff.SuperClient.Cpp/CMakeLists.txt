cmake_minimum_required(VERSION 3.20)

include(${CMAKE_CURRENT_SOURCE_DIR}/deps.cmake)

add_executable(Sheriff.SuperClient.Cpp
  src/main.cpp
  Controllers/AppController.cpp
  Views/SplashView.cpp
  Views/MenuView.cpp
  Models/AppState.cpp
)

target_include_directories(Sheriff.SuperClient.Cpp
  PRIVATE
    ${CMAKE_CURRENT_SOURCE_DIR}
    ${CMAKE_CURRENT_SOURCE_DIR}/Controllers
    ${CMAKE_CURRENT_SOURCE_DIR}/Views
    ${CMAKE_CURRENT_SOURCE_DIR}/Models
)

target_link_libraries(Sheriff.SuperClient.Cpp
  PRIVATE
    Sheriff::SuperClient::Lib
    SDL3::SDL3-static
)

set_target_properties(Sheriff.SuperClient.Cpp PROPERTIES
  OUTPUT_NAME "Sheriff.SuperClient.Cpp"
)

if(APPLE)
  set_target_properties(Sheriff.SuperClient.Cpp PROPERTIES
    MACOSX_BUNDLE TRUE
    MACOSX_BUNDLE_BUNDLE_NAME "Sheriff.SuperClient.Cpp"
    MACOSX_BUNDLE_GUI_IDENTIFIER "com.sheriff.superclient.cpp"
    MACOSX_BUNDLE_SHORT_VERSION_STRING "0.1.0"
    MACOSX_BUNDLE_BUNDLE_VERSION "0.1.0"
  )
endif()

if(WIN32)
  target_link_libraries(Sheriff.SuperClient.Cpp PRIVATE winmm imm32 setupapi version)
endif()
