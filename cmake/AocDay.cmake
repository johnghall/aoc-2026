include(GoogleTest)

# aoc_add_day(NN): the targets for one day, called from days/dayNN/CMakeLists.txt.
#   dayNN_lib   the solution (dayNN.cpp), defining aoc::part1 and aoc::part2
#   dayNN       the executable: the shared runner linked with this day's solution
#   dayNN_test  GoogleTest tests from dayNN_test.cpp, registered with CTest
function(aoc_add_day day)
  set(name day${day})

  add_library(${name}_lib ${name}.cpp)
  target_link_libraries(${name}_lib PUBLIC aoc_common PRIVATE aoc_warnings)

  add_executable(${name})
  target_link_libraries(${name} PRIVATE ${name}_lib aoc_runner)

  add_executable(${name}_test ${name}_test.cpp)
  target_link_libraries(${name}_test PRIVATE ${name}_lib GTest::gtest_main aoc_warnings)
  gtest_discover_tests(${name}_test)
endfunction()
