#pragma once

#include <string>
#include <string_view>

// Every day defines these two in its dayNN.cpp. The shared runner calls them
// with the puzzle input, and each day's tests call them with the examples.
namespace aoc {

std::string part1(std::string_view input);
std::string part2(std::string_view input);

}  // namespace aoc
