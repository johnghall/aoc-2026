#include "day01.hpp"

#include <format>
#include <string>
#include <string_view>

std::string greeting(std::string_view name) {
  return std::format("Hello {}", name);
}
