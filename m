From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghidra: 12.0.4 -> 12.1.2
Date: Sat, 13 Jun 2026 00:02:43 +0000
Message-ID: <522475.c4696653209@nixpkgs.nixlore.dev>
In-Reply-To: <522475@nixpkgs.nixlore.dev>
References: <522475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522475#issuecomment-4696653209
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 522475`
Commit: [`4c193ae1e6b84b743a43b688d26f8bf9e9f92ec1`](https://github.com/NixOS/nixpkgs/commit/4c193ae1e6b84b743a43b688d26f8bf9e9f92ec1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4c193ae1e6b84b743a43b688d26f8bf9e9f92ec1..pull/522475/head))
Merge: [`eca9bd010aafc4dad90d47efbccde0e662c7c0c7`](https://github.com/NixOS/nixpkgs/commit/eca9bd010aafc4dad90d47efbccde0e662c7c0c7)

Logs: https://github.com/tree-sapii/nixpkgs-review-gha/actions/runs/27449114295/attempts/1

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.wasm

  :white_check_mark: 11 packages built:

- ghidra
- ghidra-bin
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.gnudisassembler
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.wasm

  :white_check_mark: 11 packages built:

- ghidra
- ghidra-bin
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.gnudisassembler
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ghidra-bin
- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.wasm

  :white_check_mark: 2 packages built:

- ghidra-bin
- ghidra-extensions.ghidraninja-ghidra-scripts
