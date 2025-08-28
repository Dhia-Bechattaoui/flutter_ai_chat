cmake_minimum_required(VERSION 3.10)
project(runner LANGUAGES CXX)

set(BINARY_NAME "flutter_ai_chat")

cmake_policy(SET CMP0063 NEW)

set(CMAKE_INSTALL_RPATH "$ORIGIN/lib")

# Configure build options.
get_property(IS_MULTICONFIG GLOBAL PROPERTY GENERATOR_IS_MULTI_CONFIG)
if(IS_MULTICONFIG)
  set(CMAKE_CONFIGURATION_TYPES "Debug;Profile;Release"
    CACHE STRING "" FORCE)
else()
  if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE "Release" CACHE
      STRING "Flutter build mode" FORCE)
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
      "Debug" "Profile" "Release")
  endif()
endif()

set(CMAKE_EXE_LINKER_FLAGS_PROFILE "${CMAKE_EXE_LINKER_FLAGS_RELEASE}")
set(CMAKE_SHARED_LINKER_FLAGS_PROFILE "${CMAKE_SHARED_LINKER_FLAGS_RELEASE}")
set(CMAKE_C_FLAGS_PROFILE "${CMAKE_C_FLAGS_RELEASE}")
set(CMAKE_CXX_FLAGS_PROFILE "${CMAKE_CXX_FLAGS_RELEASE}")

# Use colored output, available in CMake 3.18+.
if(${CMAKE_VERSION} VERSION_GREATER_EQUAL "3.18")
  set(CMAKE_COLOR_MAKEFILE ON)
endif()

# Generate import library target for flutter.
# Add a custom command to copy the binary to the build output directory.
add_custom_command(TARGET flutter_ai_chat POST_BUILD
  COMMAND ${CMAKE_COMMAND} -E copy_if_different
  "${FLUTTER_EPHEMERAL_DIR}/flutter_linux/flutter_linux"
  "${CMAKE_BINARY_DIR}/intermediates_do_not_run/flutter_ai_chat"
  COMMAND ${CMAKE_COMMAND} -E copy_if_different
  "${FLUTTER_EPHEMERAL_DIR}/flutter_linux/flutter_linux"
  "${CMAKE_BINARY_DIR}/flutter_ai_chat"
  VERBATIM
)
