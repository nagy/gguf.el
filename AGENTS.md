# AGENTS.md — gguf.el

## Purpose

`gguf.el`: Emacs Lisp package that provides a major mode for viewing metadata from
GGUF (GPT-Generated Unified Format) model files. Shells out to the external
`ggufmeta` binary, which stays outside the Nix store. Emacs 30.1 or newer.
License: AGPL-3.0-or-later.

## Layout

- `gguf.el` — the mode: `gguf-open`, parsing, rendering, faces.
- `flake.nix` — `nagy.emacs` config of `github:nagy/common`, which supplies
  `melpaBuild`, the ERT phase, the lint gate and the dev shell. It states nothing
  about the package itself: version, description, licence, homepage and
  maintainers come from the header of `gguf.el`.

## Build and test

`nix flake check` builds `checks.gguf` (the package), `checks.lint` (package-lint
and checkdoc) and `checks.treefmt`.

- `nix flake check` — the gate. Run before done.
- `nix build` — the package only. There is no `test/` directory, so the ERT phase
  stays off until one exists; from then on `test/*-test.el` runs inside the build.
- `nix fmt` — treefmt with nixfmt. Never run formatters standalone.
- `nix develop` — Emacs only: `ggufmeta` is deliberately not in the store.

## Rules

- Do not hand-bump the version. `Version:` in the header plus
  `-unstable-<YYYY-MM-DD of the last commit>` is the whole version, and the header
  is its only copy.
- Keep `Version:`, the `;;; gguf.el --- <summary>` line, `URL:`,
  `SPDX-License-Identifier:` and the `Author:` address accurate: `nagy.emacs`
  reads the package metadata from the header, not from `flake.nix`, and fails
  evaluation when a field it needs is missing.
- Never silence a byte-compile warning. Fix it.
- The package shells out to `ggufmeta`. Do not bake the binary into the store, and
  do not give it a `;; NIX-EMACS-PROGRAM:` annotation.
- Keep the `flake.nix` comments that explain a non-obvious Nix line.
