# List the available recipes
default:
    @just --list

# One-time setup after cloning: enable the repo's git hooks
setup:
    git config core.hooksPath .githooks

# Configure the preset if its build folder doesn't exist yet
configure preset="debug":
    @[ -d build/{{preset}} ] || cmake --preset {{preset}}

# Build everything
build preset="debug": (configure preset)
    cmake --build --preset {{preset}}

# Build and run all tests: just test, or just test asan
test preset="debug": (build preset)
    ctest --preset {{preset}}

# Build and run one day: just run 1, or just run 1 release
run day preset="debug": (build preset)
    ./build/{{preset}}/days/day$(printf '%02d' {{day}})/day$(printf '%02d' {{day}})

# Configure, build and test from scratch, the way CI will
check:
    cmake --workflow --preset debug --fresh

# Reformat every tracked C++ file
format:
    git ls-files '*.cpp' '*.hpp' | xargs clang-format -i

# Fail if any file isn't formatted (what CI runs)
format-check:
    git ls-files '*.cpp' '*.hpp' | xargs clang-format --dry-run --Werror

# Run clang-tidy over the project
lint: (build "debug")
    run-clang-tidy -p build/debug -quiet days/
