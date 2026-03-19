From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Thu, 19 Mar 2026 11:50:09 +0000
Message-ID: <496960.c4089585041@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4089585041
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496960`
Commit: [`9b48255d3d2b50bed616bdbcb51b8e666b4638bd`](https://github.com/NixOS/nixpkgs/commit/9b48255d3d2b50bed616bdbcb51b8e666b4638bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b48255d3d2b50bed616bdbcb51b8e666b4638bd..pull/496960/head))
Merge: [`05e7d5149b3a46e4ffc686086ce7c5ee824f0d26`](https://github.com/NixOS/nixpkgs/commit/05e7d5149b3a46e4ffc686086ce7c5ee824f0d26)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/23292237030

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 32 packages built:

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
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 32 packages built:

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
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---
### `x86_64-darwin` (sandbox = true)

  :x: 23 packages failed to build:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nph
- nrpl
- promexplorer
- snekim
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native

  :white_check_mark: 2 packages built:

- nim-unwrapped
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 21 packages built:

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
- promexplorer
- snekim
- tridactyl-native
