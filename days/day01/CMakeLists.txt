add_library(day01_lib day01.cpp)
target_include_directories(day01_lib PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})
target_link_libraries(day01_lib PRIVATE aoc_warnings)

add_executable(day01 main.cpp)
target_link_libraries(day01 PRIVATE day01_lib aoc_warnings)

add_executable(day01_test day01_test.cpp)
target_link_libraries(day01_test PRIVATE day01_lib GTest::gtest_main aoc_warnings)

include(GoogleTest)
gtest_discover_tests(day01_test)
