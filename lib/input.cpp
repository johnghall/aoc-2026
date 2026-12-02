#include "aoc/input.hpp"

#include <filesystem>
#include <format>
#include <fstream>
#include <ios>
#include <iterator>
#include <stdexcept>
#include <string>

namespace aoc {

std::string read_file(const std::filesystem::path& path) {
  std::ifstream file(path, std::ios::binary);
  if (!file) {
    throw std::runtime_error(std::format("cannot open {}", path.string()));
  }
  return {std::istreambuf_iterator<char>(file),
          std::istreambuf_iterator<char>()};
}

}  // namespace aoc
