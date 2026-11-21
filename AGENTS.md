# AGENTS.md — gguf.el

## Purpose

`gguf.el`: Emacs Lisp package that provides a major mode for viewing metadata from
GGUF (GPT-Generated Unified Format) model files. Shells out to the external
`ggufmeta` binary, which stays outside the Nix store. Emacs 30.1 or newer.
License: AGPL-3.0-or-later.

## Layout

- `gguf.el` — the mode: `gguf-open`, parsing, rendering, faces.
- `flake.nix` — flake-parts flake that builds the `gguf` package through
  `melpaBuild`, plus checks, devShell and treefmt.

## Build and test

- `nix flake check` — package, tests, lint, treefmt. Run before done.
- `nix build` — the package.
- `nix fmt` — treefmt with nixfmt. Never run formatters standalone.

## Rules

- `git add` a new file, or `nix build` cannot see it.
- Do not hand-bump the version. The flake passes `self` into `outputs` and derives
  `0-unstable-YYYY-MM-DD` from the source tree date, with an epoch fallback for
  non-git sources.
- Byte-compilation warnings fail the build through
  `turnCompilationWarningToError`. Fix them, do not silence them.
- The package shells out to `ggufmeta`. Do not bake the binary into the store.
