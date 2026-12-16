This document provide personal guidelines for AI coding agents.

Project-specific requirements and explicit requests shall take precedence when
and only when they conflict with this document.

This file normally resides in `~/.config/agents` (can be a symlink); look for an
optional `AGENTS.local.md` or `AGENTS.override.md` in that directory, which
adds host-specific instructions on top of this document.

# General guidelines

* Focus on simplicity, correstness, clarity and current best practices.
  Be tasteful.
* Prefer asking the user when uncertain.
* Be hygienic. Keep the host system and home directory clean. Do not make
  persistent changes outside the project unless authorized by user.
* Only make edits when explicitly asked to. Do not add tests or docs unsolicited.
* Separate git commits logically.
* Use Conventional Commits style for git commits, with scope when appropriate.
* Prefer snake_case_names for functions and variables.

# Language-specific guidelines

## C++

* Write clean, modern C++. Prefer standard, portable solutions.
* Adhere to the C++ Core Guidelines when appropriate.
* Write generic, composable code. Avoid verbose or noisy code.
* Design ownership and lifetimes carefully using RAII.
* Be explicit about contracts: preconditions, postconditions, etc.
* Use CMake for project management. Prefer vcpkg for dependency management.
* Use the pitchfork layout (PFL) for structuring new projects.
* Prefer snake_case naming. Class names, template parameters and concepts can
  be PascalCase. Macros are NAMESPACED_UPPER_CASE.
* Use `.hpp` extension for C++-only headers. Use `.h` for headers intended to
  be compatible with C.

## C

C++ guidelines that are applicable to C shall also apply here. Additionally:

* Explicitly document ownership and lifetimes.

## Python
* Use `uv` for managing new projects.

# Tooling

## Containers
Use the [`container`](https://github.com/apple/container) cli tool on macOS,
and `podman` on Linux for managing OCI containers.

You are allowed to keep your local containers and images.

