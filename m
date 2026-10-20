From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: skip missing docstring-parser tests
Date: Tue, 20 Oct 2026 21:57:47 +0000
Message-ID: <576491.c6302614235@nixpkgs.nixlore.dev>
In-Reply-To: <576491@nixpkgs.nixlore.dev>
References: <576491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576491#issuecomment-6302614235
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 576491`
Commit: [`52ebd52fdf4d63488933955f12b60d14e6a3d7f2`](https://github.com/NixOS/nixpkgs/commit/52ebd52fdf4d63488933955f12b60d14e6a3d7f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52ebd52fdf4d63488933955f12b60d14e6a3d7f2..pull/576491/head))
Merge: [`b18839d165f79f43eda74d1fd30cdaeacf5e95b3`](https://github.com/NixOS/nixpkgs/commit/b18839d165f79f43eda74d1fd30cdaeacf5e95b3)

Triggered by @limwa (13498603)
Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/39470968058/attempts/3

---
### `x86_64-linux`
:x: 5 packages failed to build:

- python313Packages.deal
- python313Packages.icontract
- python313Packages.pylddwrap
- python313Packages.pysfcgal
- python314Packages.pysfcgal
:white_check_mark: 3 packages built:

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
### `aarch64-darwin` (sandbox = relaxed)
:x: 6 packages failed to build:

- python313Packages.deal
- python313Packages.icontract
- python313Packages.pysfcgal
- python314Packages.deal
- python314Packages.icontract
- python314Packages.pysfcgal
