---
name: git-version
description: >-
  Guide for using the git-version vcpkg CMake helper port (git_version_add_library)
  to embed a Git version string at build time with automatic rebuilds when .git
  metadata changes.
---

# Using `git-version`

`git-version` is a script-only vcpkg port that provides `git_version_add_library(...)`.
It generates a small static library containing a single translation unit (`version.cpp`)
and public header (`FILE_SET HEADERS`) returning the result of
`git describe --tags --always --dirty` (with a configurable fallback).

When files in `.git/` (`HEAD`, `index`, `packed-refs`, `logs/HEAD`, `refs/heads`,
`refs/tags`, and `refs/*`) change, Ninja/CMake regenerates and recompiles only
`version.cpp` and relinks dependent targets.

## `vcpkg.json`

```json
{
  "dependencies": [
    "git-version"
  ]
}
```

## `CMakeLists.txt`

```cmake
find_package(git-version CONFIG REQUIRED)

git_version_add_library(my_version
    HEADER "my_app/version.hpp"
    NAMESPACE "my_app"
    FUNCTION "appVersion"
    FALLBACK "${PROJECT_VERSION}"
)

target_link_libraries(my_app PRIVATE my_version)
```

### Parameters

- `HEADER` (default: `version.hpp`): Relative include path for the generated header.
- `NAMESPACE` (default: `version`): C++ namespace for the version function.
- `FUNCTION` (default: `appVersion`): Function name (`[[nodiscard]] std::string_view <fn>() noexcept`).
- `FALLBACK` (default: `${PROJECT_VERSION}`): Fallback version when Git is unavailable.
- `SOURCE_DIR` (default: `${CMAKE_SOURCE_DIR}`): Repository root where `git` is executed.
