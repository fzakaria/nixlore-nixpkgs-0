From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: 2.2.12 -> 2.4.0
Date: Wed, 04 Nov 2026 10:32:13 +0000
Message-ID: <583124.c6628495586@nixpkgs.nixlore.dev>
In-Reply-To: <583124@nixpkgs.nixlore.dev>
References: <583124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583124#issuecomment-6628495586
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 583124`
Commit: [`9e3ce346d704337ccc1f55a72bc56ea841d21709`](https://github.com/NixOS/nixpkgs/commit/9e3ce346d704337ccc1f55a72bc56ea841d21709) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9e3ce346d704337ccc1f55a72bc56ea841d21709..pull/583124/head))
Merge: [`c1f9b5f8296f6e2fed59b3289ded2a8acd230d4e`](https://github.com/NixOS/nixpkgs/commit/c1f9b5f8296f6e2fed59b3289ded2a8acd230d4e)

Triggered by @mirdukkkkk (69540930)
Logs: https://github.com/mirdukkkkk/nixpkgs-review-gha/actions/runs/41811846343/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages blacklisted:

- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
:x: 2 packages failed to build:

- balls
- nph
:white_check_mark: 22 packages built:

- c2nim
- chawan
- emocli
- base45
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nimmm
- nitch
- snekim
- swaycwd
- hottext
- tridactyl-native
- ttop
- terminal-oscilloscope
- auto-editor

---
### `aarch64-linux`
:fast_forward: 3 packages blacklisted:

- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
:x: 2 packages failed to build:

- balls
- nph
:white_check_mark: 22 packages built:

- base45
- c2nim
- chawan
- emocli
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nimmm
- nitch
- snekim
- swaycwd
- terminal-oscilloscope
- tridactyl-native
- ttop
- hottext
- auto-editor

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 3 packages blacklisted:

- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
:x: 1 package failed to build:

- nph
:white_check_mark: 16 packages built:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- snekim
- tridactyl-native
