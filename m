From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendMkDerivation: provide cumulation attribute and optimise
Date: Fri, 28 Aug 2026 23:43:39 +0000
Message-ID: <556984.c5458909410@nixpkgs.nixlore.dev>
In-Reply-To: <556984@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984#issuecomment-5458909410
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 556984`
Commit: [`ee97a94186ef69b4dfcd9cd4f9571921edcc1801`](https://github.com/NixOS/nixpkgs/commit/ee97a94186ef69b4dfcd9cd4f9571921edcc1801) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee97a94186ef69b4dfcd9cd4f9571921edcc1801..pull/556984/head))
Merge: [`81524693480693afb0ecabbeba44fdd14b5268fd`](https://github.com/NixOS/nixpkgs/commit/81524693480693afb0ecabbeba44fdd14b5268fd)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/33220634785/attempts/2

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
