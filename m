From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.isFunction, lib.functionArgs: fix correctness when taking nested functors
Date: Thu, 15 Oct 2026 23:49:47 +0000
Message-ID: <574597.c6204691804@nixpkgs.nixlore.dev>
In-Reply-To: <574597@nixpkgs.nixlore.dev>
References: <574597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574597#issuecomment-6204691804
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 574597`
Commit: [`653dd12f1ca0cea9557bdf1fddb01d2fbf534248`](https://github.com/NixOS/nixpkgs/commit/653dd12f1ca0cea9557bdf1fddb01d2fbf534248) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/653dd12f1ca0cea9557bdf1fddb01d2fbf534248..pull/574597/head))
Merge: [`8fedf38debed3bb922584a31b5dcbeb0f4c1acc2`](https://github.com/NixOS/nixpkgs/commit/8fedf38debed3bb922584a31b5dcbeb0f4c1acc2)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/38808393759/attempts/4

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.lib-tests
