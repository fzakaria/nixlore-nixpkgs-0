From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.isFunction, lib.functionArgs: fix correctness when taking nested functors
Date: Thu, 15 Oct 2026 22:56:57 +0000
Message-ID: <574597.c6204001730@nixpkgs.nixlore.dev>
In-Reply-To: <574597@nixpkgs.nixlore.dev>
References: <574597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574597#issuecomment-6204001730
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 574597`
Commit: [`ce0e7ebd2bca69335bdf282d84fc34a040eb3cd9`](https://github.com/NixOS/nixpkgs/commit/ce0e7ebd2bca69335bdf282d84fc34a040eb3cd9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce0e7ebd2bca69335bdf282d84fc34a040eb3cd9..pull/574597/head))
Merge: [`e99408ffe1acc2d07b0dcad94cb7741975985f19`](https://github.com/NixOS/nixpkgs/commit/e99408ffe1acc2d07b0dcad94cb7741975985f19)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/38808393759/attempts/3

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
