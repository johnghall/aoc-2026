add_library(aoc_common input.cpp)
target_include_directories(aoc_common PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(aoc_common PRIVATE aoc_warnings)

add_library(aoc_runner OBJECT runner.cpp)
target_link_libraries(aoc_runner PRIVATE aoc_common aoc_warnings)
