From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tclPackages.expect: 5.45.4 -> 6.0a2 (top-level expect stays at version 5)
Date: Sun, 09 Aug 2026 11:54:24 +0000
Message-ID: <542204.c5231380511@nixpkgs.nixlore.dev>
In-Reply-To: <542204@nixpkgs.nixlore.dev>
References: <542204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542204#issuecomment-5231380511
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 542204`
Commit: [`e8f0867158f4b6bcf04b1861c52c364b47417ccf`](https://github.com/NixOS/nixpkgs/commit/e8f0867158f4b6bcf04b1861c52c364b47417ccf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8f0867158f4b6bcf04b1861c52c364b47417ccf..pull/542204/head))
Merge: [`6130a14cd85c2f9c30b8cb27d6d0f8c1433b94dc`](https://github.com/NixOS/nixpkgs/commit/6130a14cd85c2f9c30b8cb27d6d0f8c1433b94dc)

Triggered by @fgaz (8182846)
Logs: https://github.com/fgaz/nixpkgs-review-gha/actions/runs/31311540910/attempts/1

---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- tcl8Packages.expect
- tcl9Packages.expect
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- tcl8Packages.expect
- tcl9Packages.expect
- tests.config-nix-unit

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- tests.config-nix-unit
:white_check_mark: 2 packages built:

- tcl8Packages.expect
- tcl9Packages.expect
