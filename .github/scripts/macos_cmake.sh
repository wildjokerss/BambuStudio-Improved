# Source this file: puts CMake 3.31.0 first on PATH for the current step.
# Uses the official universal binary, because "brew extract" needs the
# homebrew/core tap, which GitHub's macOS runners no longer have.
cmake_name=cmake-3.31.0-macos-universal
cmake_dir="${RUNNER_TEMP:-/tmp}/$cmake_name"
if [ ! -x "$cmake_dir/CMake.app/Contents/bin/cmake" ]; then
    # Not the Homebrew curl: it stops working once the deps job uninstalls zstd.
    /usr/bin/curl -fsSL --retry 3 -o "$cmake_dir.tar.gz" \
        "https://github.com/Kitware/CMake/releases/download/v3.31.0/$cmake_name.tar.gz"
    echo "50d5b9f370e71c8eee87c123b7fb9272caf2bf2b372ea7c9423f10f1cd52813b  $cmake_dir.tar.gz" | shasum -a 256 -c -
    tar -xzf "$cmake_dir.tar.gz" -C "$(dirname "$cmake_dir")"
fi
export PATH="$cmake_dir/CMake.app/Contents/bin:$PATH"
cmake --version
