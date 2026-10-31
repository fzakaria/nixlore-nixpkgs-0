From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (ghidra|ghidra-bin): 12.1.4 -> 12.2; ghidra-extensions.ghidra-firmware-utils: 2026.01.14 -> 2026.08.31; ghidra-extensions.kaiju: 260309 -> 261023; ghidra-extensions.findcrypt: 3.1.10 -> 3.1.11
Date: Sat, 31 Oct 2026 18:27:41 +0000
Message-ID: <578183.c6547433040@nixpkgs.nixlore.dev>
In-Reply-To: <578183@nixpkgs.nixlore.dev>
References: <578183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578183#issuecomment-6547433040
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#578183](https://github.com/NixOS/nixpkgs/pull/578183)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 578183`
Commit: [`04bb835ad7375489b159f7ad54a775192d51d892`](https://github.com/NixOS/nixpkgs/commit/04bb835ad7375489b159f7ad54a775192d51d892) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04bb835ad7375489b159f7ad54a775192d51d892..pull/578183/head))
Merge: [`84bdc93f0685f4eacf9267f25aec0c7f1d61119c`](https://github.com/NixOS/nixpkgs/commit/84bdc93f0685f4eacf9267f25aec0c7f1d61119c)

Logs: https://github.com/debtquity/nixpkgs-review-gha/actions/runs/41223974389/attempts/1

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.lightkeeper
- ghidra-extensions.reva

  :white_check_mark: 11 packages built:

- ghidra-bin
- ghidra
- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.ghidralib
- ghidra-extensions.gnudisassembler
- ghidra-extensions.machinelearning
- ghidra-extensions.ret-sync
- ghidra-extensions.sleighdevtools
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.kaiju

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.lightkeeper
- ghidra-extensions.reva
- ghidra-extensions.ghidra-delinker-extension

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
- ghidra-extensions.kaiju
- ghidra-extensions.sleighdevtools

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- ghidra-extensions.findcrypt
- ghidra-extensions.ghidra-delinker-extension
- ghidra-extensions.ghidra-firmware-utils
- ghidra-extensions.ghidra-golanganalyzerextension
- ghidra-extensions.kaiju
- ghidra-extensions.lightkeeper
- ghidra-extensions.ret-sync
- ghidra-extensions.reva

  :white_check_mark: 6 packages built:

- ghidra
- ghidra-bin
- ghidra-extensions.ghidralib
- ghidra-extensions.ghidraninja-ghidra-scripts
- ghidra-extensions.machinelearning
- ghidra-extensions.sleighdevtools
