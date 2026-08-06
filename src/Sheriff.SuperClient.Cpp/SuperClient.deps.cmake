# Sheriff.SuperClient.Cpp project references (NuGet.Config companion)
# Maps dotnet-style package sources to CMake targets.

set(SUPERCLIENT_LIB_PROJECT "Sheriff.SuperClient.Lib")
set(SUPERCLIENT_LIB_CMAKE_DIR "${CMAKE_CURRENT_LIST_DIR}/../${SUPERCLIENT_LIB_PROJECT}")

if(NOT TARGET Sheriff::SuperClient::Lib)
  if(EXISTS "${SUPERCLIENT_LIB_CMAKE_DIR}/CMakeLists.txt")
    add_subdirectory("${SUPERCLIENT_LIB_CMAKE_DIR}" "${CMAKE_BINARY_DIR}/deps/${SUPERCLIENT_LIB_PROJECT}")
  else()
    message(FATAL_ERROR "Sheriff.SuperClient.Lib not found at ${SUPERCLIENT_LIB_CMAKE_DIR}")
  endif()
endif()

function(superclient_link_lib target)
  target_link_libraries(${target} PRIVATE Sheriff::SuperClient::Lib)
endfunction()
