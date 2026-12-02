#include <cstdio>
#include <cstdlib>
#include <exception>
#include <print>

#include "day01.hpp"

int main() {
  try {
    std::println("{}", greeting("test"));
    return EXIT_SUCCESS;
  } catch (const std::exception& e) {
    std::fputs(e.what(), stderr);
    std::fputs("\n", stderr);
  } catch (...) {
    std::fputs("unknown error\n", stderr);
  }
  return EXIT_FAILURE;
}
