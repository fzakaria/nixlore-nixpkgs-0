From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (ghidra|ghidra-bin): 12.1.4 -> 12.2; ghidra-extensions.ghidra-firmware-utils: 2026.01.14 -> 2026.08.31; ghidra-extensions.kaiju: 260309 -> 261023; ghidra-extensions.findcrypt: 3.1.10 -> 3.1.11
Date: Sat, 31 Oct 2026 15:44:12 +0000
Message-ID: <578183.c6545571732@nixpkgs.nixlore.dev>
In-Reply-To: <578183@nixpkgs.nixlore.dev>
References: <578183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578183#issuecomment-6545571732
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 578183`
Commit: [`448ca76f342f99320f513c87a6554b4fc8bd139c`](https://github.com/NixOS/nixpkgs/commit/448ca76f342f99320f513c87a6554b4fc8bd139c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/448ca76f342f99320f513c87a6554b4fc8bd139c..pull/578183/head))
Merge: [`d21a054a27d61ad01c68b3d564638acf97d69dc9`](https://github.com/NixOS/nixpkgs/commit/d21a054a27d61ad01c68b3d564638acf97d69dc9)

Triggered by @debtquity (225436867)
Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/41213421946/attempts/1

---
### `x86_64-linux`
:x: 4 packages failed to build:

- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.lightkeeper
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.reva
:white_check_mark: 11 packages built:

- ghidra-bin
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidralib
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.gnudisassembler
- ghidra-extensions.kaiju
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.ghidraninja-ghidra-scripts

---
### `aarch64-linux`
:x: 4 packages failed to build:

- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.lightkeeper
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.reva
:white_check_mark: 11 packages built:

- ghidra-bin
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidralib
- ghidra-extensions.gnudisassembler
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.kaiju

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 11 packages failed to build:

- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.reva
- ghidra-extensions.sleighdevtools
:white_check_mark: 3 packages built:

- ghidra-bin
- ghidra-extensions.ghidralib
- ghidra-extensions.ghidraninja-ghidra-scripts
