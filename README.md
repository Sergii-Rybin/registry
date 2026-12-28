# Custom vcpkg Registry

Personal [vcpkg](https://github.com/microsoft/vcpkg) git registry containing reusable C++ ports.

## Available Ports

- **`cpp26-compat`** — Zero-dependency header-only C++23 compatibility shims for `Generator`, `ISpanStream`, `parseIso8601Utc`, and `MoveOnlyFunction` (`cpp26_compat::cpp26_compat`).
- **`log`** — Zero-dependency header-only C++23 logging library with thread-safe overridable sink (`log::log`).
- **`contracts`** — Zero-dependency header-only C++23 contract enforcement library with optional violation hook and `std::stacktrace` support (`contracts::contracts`).
- **`cpp-bestpractices`** — Composable CMake `INTERFACE` targets for compiler warnings (`lite`, `cpp-bestpractices`, `paranoid`, `werror`), STL `hardening`, and sanitizers (`asan`, `tsan`).
- **`docs-render`** — Inja-powered host CLI tool and CMake helper for rendering documentation with live code snippets, JSON metadata, and verified executable outputs.
- **`git-version`** — CMake helper port (`git_version_add_library`) that embeds the Git version string at build time and automatically rebuilds when `.git` metadata changes.
- **`subprocess`** — Modern C++23 cross-platform subprocess library for Linux and Windows (header + C++23 module).
- **`typelist`** — Canonical C++23 module typelist library with optional C++26 reflection variant (`typelist.reflect`).
- **`pulse`** — Header-only C++23 compile-time type-routed signals library with optional C++26 static reflection layer (`pulse_meta.hpp`).
- **`overloaded`** — Header-only implementation of the `overloaded` visitor pattern for `std::variant`.
- **`mm`** — Modern C++23 memory-mapped files library (`MM::mm`).
- **`drive-info`** — Cross-platform C++23 library for drive discovery, partition UIDs, encryption, S.M.A.R.T., and hot-plug monitoring (`drive_info::drive_info`).
- **`omnis-core`** — Distributed C++23 `tag-model` metadata core library shared by `omnis-cli` and `omnis-qt` (`omnis::core`).
- **`runes`** — Modern C++23 library for pure string, string-like, lexical path, and hash utilities (`runes::runes`, header + C++23 module).
- **`cli11-bash-complete`** — Header-only C++23 library that adds dynamic Bash tab completion to CLI11 applications (`cli11_bash_complete::cli11_bash_complete`).

## Usage

Add this registry to your project's `vcpkg-configuration.json`:

```json
{
  "$schema": "https://raw.githubusercontent.com/microsoft/vcpkg-tool/main/docs/vcpkg-configuration.schema.json",
  "default-registry": {
    "kind": "git",
    "repository": "https://github.com/microsoft/vcpkg",
    "baseline": "<vcpkg-commit-sha>"
  },
  "registries": [
    {
      "kind": "git",
      "repository": "https://github.com/sergii-rybin/registry.git",
      "baseline": "<registry-commit-sha>",
      "packages": [
        "cpp-bestpractices",
        "docs-render",
        "overloaded"
      ]
    }
  ]
}
```

Then run `vcpkg x-update-baseline` in your consumer repository to pin the latest `baseline` commits.

## Syncing Upstream Releases

Run `./scripts/sync-ports.sh` from the repository root (or trigger the **Sync Registry Ports** GitHub Actions workflow) to check upstream repositories for newer release tags and update `ports/` and `versions/`.
