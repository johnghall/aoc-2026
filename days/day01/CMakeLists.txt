add_library(day01_lib day01.cpp)
target_include_directories(day01_lib PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(day01 main.cpp)
target_link_libraries(day01 PRIVATE day01_lib)

add_executable(day01_test day01_test.cpp)
target_link_libraries(day01_test PRIVATE day01_lib GTest::gtest_main)

include(GoogleTest)
gtest_discover_tests(day01_test)
