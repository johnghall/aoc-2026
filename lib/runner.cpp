// The shared main() for every day: reads the input file named on the command
// line and prints both parts' answers.
#include <cstddef>
#include <cstdio>
#include <cstdlib>
#include <exception>
#include <print>
#include <span>
#include <string>

#include "aoc/input.hpp"
#include "aoc/solution.hpp"

int main(int argc, char** argv) {
  const std::span args(argv, static_cast<std::size_t>(argc));
  if (args.size() != 2) {
    std::fputs("usage: dayNN <input file>\n", stderr);
    return EXIT_FAILURE;
  }
  try {
    const std::string input = aoc::read_file(args.back());
    std::println("Part 1: {}", aoc::part1(input));
    std::println("Part 2: {}", aoc::part2(input));
    return EXIT_SUCCESS;
  } catch (const std::exception& e) {
    std::fputs(e.what(), stderr);
    std::fputs("\n", stderr);
  } catch (...) {
    std::fputs("unknown error\n", stderr);
  }
  return EXIT_FAILURE;
}
