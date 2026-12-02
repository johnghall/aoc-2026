# List the available recipes
default:
    @just --list

# Configure the preset if its build folder doesn't exist yet
configure preset="debug":
    @[ -d build/{{preset}} ] || cmake --preset {{preset}}

# Build everything
build preset="debug": (configure preset)
    cmake --build --preset {{preset}}

# Build and run all tests
test: (build "debug")
    ctest --preset debug

# Build and run one day: just run 1, or just run 1 release
run day preset="debug": (build preset)
    ./build/{{preset}}/days/day$(printf '%02d' {{day}})/day$(printf '%02d' {{day}})

# Configure, build and test from scratch, the way CI will
check:
    cmake --workflow --preset debug --fresh
