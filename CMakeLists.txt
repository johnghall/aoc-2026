cmake_minimum_required(VERSION 4.5)

project (aoc2026 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_CXX_SCAN_FOR_MODULES OFF)

find_program(CCACHE_PROGRAM ccache)
if(CCACHE_PROGRAM)
  set(CMAKE_CXX_COMPILER_LAUNCHER ${CCACHE_PROGRAM})
endif()

enable_testing()

include(FetchContent)
FetchContent_Declare(
  googletest
  URL https://github.com/google/googletest/archive/refs/tags/v1.18.0.tar.gz
)
FetchContent_MakeAvailable(googletest)

list(APPEND CMAKE_MODULE_PATH ${CMAKE_SOURCE_DIR}/cmake)
include(Warnings)
include(AocDay)

add_subdirectory(lib)

# Add every day that has a folder. Configure reruns when days/ changes, so a
# new day is picked up on the next build.
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS ${CMAKE_SOURCE_DIR}/days)
foreach(n RANGE 1 12)
  if(n LESS 10)
    set(n 0${n})
  endif()
  if(EXISTS ${CMAKE_SOURCE_DIR}/days/day${n}/CMakeLists.txt)
    add_subdirectory(days/day${n})
  endif()
endforeach()
