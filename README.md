# Advent of Code 2026

My solutions to [Advent of Code 2026](https://adventofcode.com/2026), written in C++.

Puzzle inputs and puzzle text are not committed, as the [AoC about page](https://adventofcode.com/2026/about) asks. Put your own inputs under `inputs/` (gitignored).

## Requirements

Tested with:

- GCC 16.2 or Clang 23.1
- CMake 4.5
- Ninja 1.13
- clang-format and clang-tidy 23
- just 1.59
- ccache 4.14 (optional, used automatically when installed)

## Development

After cloning, run `just setup` once to enable the pre-commit format check. `just` lists every recipe; the common ones are `just new <day>` (start a day from `templates/day`), `just test`, `just run <day>` (runs on `inputs/dayNN.txt`), `just lint` and `just format`.

Each day defines `aoc::part1` and `aoc::part2` (declared in `lib/aoc/solution.hpp`) in `days/dayNN/dayNN.cpp`, with example tests in `dayNN_test.cpp`. A shared runner in `lib/` reads the input and prints both answers.
