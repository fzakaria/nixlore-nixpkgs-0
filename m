From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: skip missing docstring-parser tests
Date: Wed, 21 Oct 2026 15:56:23 +0000
Message-ID: <576491.c6320338745@nixpkgs.nixlore.dev>
In-Reply-To: <576491@nixpkgs.nixlore.dev>
References: <576491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576491#issuecomment-6320338745
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 576491`
Commit: [`52ebd52fdf4d63488933955f12b60d14e6a3d7f2`](https://github.com/NixOS/nixpkgs/commit/52ebd52fdf4d63488933955f12b60d14e6a3d7f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52ebd52fdf4d63488933955f12b60d14e6a3d7f2..pull/576491/head))
Merge: [`bdf9e90a15cad9d9a0c87754312700dc205d8fa7`](https://github.com/NixOS/nixpkgs/commit/bdf9e90a15cad9d9a0c87754312700dc205d8fa7)

Triggered by @limwa (13498603)
Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/39629039195/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.pysfcgal
- python314Packages.pysfcgal
:white_check_mark: 6 packages built:

- python313Packages.deal
- python313Packages.icontract
- python313Packages.pylddwrap
- python314Packages.deal
- python314Packages.icontract
- python314Packages.pylddwrap

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python313Packages.pysfcgal
- python314Packages.pysfcgal
:white_check_mark: 6 packages built:

- python313Packages.deal
- python313Packages.icontract
- python313Packages.pylddwrap
- python314Packages.deal
- python314Packages.icontract
- python314Packages.pylddwrap

---
### `aarch64-darwin` (sandbox = true)
:x: 2 packages failed to build:

- python313Packages.pysfcgal
- python314Packages.pysfcgal
:white_check_mark: 4 packages built:

- python313Packages.deal
- python313Packages.icontract
- python314Packages.deal
- python314Packages.icontract
