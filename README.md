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

After cloning, run `just setup` once to enable the pre-commit format check. `just` lists every recipe; the common ones are `just test`, `just run <day>`, `just lint` and `just format`.
