#pragma once

#include <filesystem>
#include <string>

namespace aoc {

// The whole file as one string. Throws std::runtime_error if it can't be read.
std::string read_file(const std::filesystem::path& path);

}  // namespace aoc
