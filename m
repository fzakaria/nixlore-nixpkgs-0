From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Wed, 10 Jun 2026 03:25:40 +0000
Message-ID: <496960.c4666154173@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4666154173
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 496960`
Commit: [`3476348f291a86a5636629ab38973697ee2978b8`](https://github.com/NixOS/nixpkgs/commit/3476348f291a86a5636629ab38973697ee2978b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3476348f291a86a5636629ab38973697ee2978b8..pull/496960/head))
Merge: [`3592a4ea601548306c3060f4368e97b541db95b9`](https://github.com/NixOS/nixpkgs/commit/3592a4ea601548306c3060f4368e97b541db95b9)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/27249652211

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 33 packages built:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nixpkgs-manual
- nph
- nrpl
- promexplorer
- snekim
- swaycwd
- taskopen
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 33 packages built:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nixpkgs-manual
- nph
- nrpl
- promexplorer
- snekim
- swaycwd
- taskopen
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- auto-editor
- nrpl
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 21 packages built:

- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nixpkgs-manual
- nph
- promexplorer
- snekim
- taskopen
- tridactyl-native

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 23 packages built:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nixpkgs-manual
- nph
- nrpl
- promexplorer
- snekim
- taskopen
- tridactyl-native
