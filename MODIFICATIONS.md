# Modifications to upstream MoonLLVM

This repository is a fork of **moonbitlang/MoonLLVM**
(<https://github.com/moonbitlang/MoonLLVM>), published as
wzzc-dev/MoonLLVM. It is licensed under the Apache License, Version 2.0
(see LICENSE). This file is the modification notice required by
Apache License §4(b) for a distributed modified version of a work.

Measured 2026-12-25 against `upstream/master` at `c544958`
(2026-10-29):

- Fork HEAD: `e354751` (2026-12-22)
- Commits ahead of `upstream/master`: 3
  (`4660ff9`, `2f4ad4c`, `e354751`)
- Diff: 88 files changed, 1463 insertions(+), 597 deletions(-)
  (`git diff --shortstat upstream/master..HEAD`)

## What changed

The fork only adapts upstream to the current MoonBit toolchain
(`moon 0.1.20261126`); no new IR features were added.

- `4660ff9` (2026-12-22) — cherry-pick of the upstream unmerged branch
  `codex/current-toolchain-warnings-20261030` (commit `8ed9dd3`):
  preserve LLVM formatting while resolving current-toolchain warnings
  (54 `Error [4015]` dot-call sites on trait objects, e.g. `&Type`
  `to_string`/`getBitWidth` impl methods that are no longer promoted
  implicitly). Mostly `IR/` (62 files) and `MachineIR/` (13 files),
  plus `aarch64/`, `riscv64/`, `int8/`, `uint8/` and `test/type.mbt`.
- `2f4ad4c` (2026-12-22) — `moon fmt` for the current toolchain
  (41 `.mbt` files, e.g. `derive(...)` → `#derive(...)`).
- `e354751` (2026-12-22) — refresh generated package interfaces with
  `moon info` (6 `.mbti` files).

`moon.mod` was not modified relative to upstream master.

## Upstream PR status (verified 2026-12-25 with `gh pr list`)

Open PRs against moonbitlang/MoonLLVM include #6, #7, #8 and #14
(all OPEN). The current toolchain fixes in this fork correspond to
PR #14 ("fix: resolve current toolchain warnings, preserving LLVM
formatting").
