From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: fix <pkg>.overridePythonAttrs correctness regarding meta.problems.unsupportedPython
Date: Wed, 14 Oct 2026 22:08:26 +0000
Message-ID: <570621.c6179561428@nixpkgs.nixlore.dev>
In-Reply-To: <570621@nixpkgs.nixlore.dev>
References: <570621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570621#issuecomment-6179561428
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 570621`
Commit: [`85831189d6c6e51b36393f9b223e20dbe3ec3d89`](https://github.com/NixOS/nixpkgs/commit/85831189d6c6e51b36393f9b223e20dbe3ec3d89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85831189d6c6e51b36393f9b223e20dbe3ec3d89..pull/570621/head))
Merge: [`7ba601b5ae9cb6440da0b52ec330ebd0ccf7f658`](https://github.com/NixOS/nixpkgs/commit/7ba601b5ae9cb6440da0b52ec330ebd0ccf7f658)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/38645015363/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.overriding

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.overriding

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.overriding
