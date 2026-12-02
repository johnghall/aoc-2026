add_library(day01_lib day01.cpp)
target_include_directories(day01_lib PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(day01 main.cpp)
target_link_libraries(day01 PRIVATE day01_lib)

