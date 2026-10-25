From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nim-unwrapped: drop support for pcre
Date: Sun, 25 Oct 2026 17:49:37 +0000
Message-ID: <578899.c6401048081@nixpkgs.nixlore.dev>
In-Reply-To: <578899@nixpkgs.nixlore.dev>
References: <578899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578899#issuecomment-6401048081
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 578899`
Commit: [`f69556637313140c42ee45a35d8d50260f2cc682`](https://github.com/NixOS/nixpkgs/commit/f69556637313140c42ee45a35d8d50260f2cc682) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f69556637313140c42ee45a35d8d50260f2cc682..pull/578899/head))
Merge: [`d14cc72f7edc587de83888cdaf8034e52c8d086a`](https://github.com/NixOS/nixpkgs/commit/d14cc72f7edc587de83888cdaf8034e52c8d086a)

Triggered by @daylinmorgan (47667941)
Logs: https://github.com/daylinmorgan/nixpkgs-review-gha/actions/runs/40215047230/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- nimdow
- nitter
- promexplorer
- taskopen
:white_check_mark: 27 packages built:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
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
- nph
- snekim
- swaycwd
- terminal-oscilloscope
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---
### `aarch64-linux`
:x: 4 packages failed to build:

- nimdow
- nitter
- promexplorer
- taskopen
:white_check_mark: 27 packages built:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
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
- nph
- snekim
- swaycwd
- terminal-oscilloscope
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- nitter
- promexplorer
- taskopen
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
:white_check_mark: 17 packages built:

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
- nph
- snekim
- tridactyl-native
