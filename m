From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Tree-wide: pass -P to python3 when running Python scripts directly from the store
Date: Wed, 18 Nov 2026 00:39:30 +0000
Message-ID: <589612.c6965358786@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612#issuecomment-6965358786
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589612`
Commit: [`be3919a0ae0d50c1be9488db1ba0f171e4ff0678`](https://github.com/NixOS/nixpkgs/commit/be3919a0ae0d50c1be9488db1ba0f171e4ff0678) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be3919a0ae0d50c1be9488db1ba0f171e4ff0678..pull/589612/head))
Merge: [`30cfb3c5fb39ab888d307403a649acf760e6ac05`](https://github.com/NixOS/nixpkgs/commit/30cfb3c5fb39ab888d307403a649acf760e6ac05)

Triggered by @limwa (13498603)
Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/44175219157/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages blacklisted:

- nixos-install-tools
- tests.writers.simple.fsharpNoNugetDeps
- tests.nixos-functions.nixos-test
:white_check_mark: 14 packages built:

- anyk
- nixpkgs-manual
- dictdDBs.wiktionary
- cynthion
- python313Packages.cynthion
- python313Packages.snappy
- python313Packages.tkinter-gl
- python314Packages.tkinter-gl
- python314Packages.snappy
- python314Packages.cynthion
- tests.nixosOptionsDoc.commonMark
- snappy-topology
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

---
### `aarch64-linux`
:fast_forward: 3 packages blacklisted:

- nixos-install-tools
- tests.writers.simple.fsharpNoNugetDeps
- tests.nixos-functions.nixos-test
:white_check_mark: 14 packages built:

- anyk
- nixpkgs-manual
- dictdDBs.wiktionary
- cynthion
- python313Packages.cynthion
- python313Packages.tkinter-gl
- python313Packages.snappy
- python314Packages.tkinter-gl
- snappy-topology
- python314Packages.cynthion
- tests.nixosOptionsDoc.commonMark
- python314Packages.snappy
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

---
### `aarch64-darwin` (sandbox = true)
:fast_forward: 1 package blacklisted:

- tests.writers.simple.fsharpNoNugetDeps
:white_check_mark: 13 packages built:

- cynthion
- dictdDBs.wiktionary
- nixpkgs-manual
- python313Packages.cynthion
- python313Packages.snappy
- python313Packages.tkinter-gl
- python314Packages.cynthion
- python314Packages.snappy
- python314Packages.tkinter-gl
- snappy-topology
- tests.nixosOptionsDoc.commonMark
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
