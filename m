From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendMkDerivation: provide cumulation attribute and optimise
Date: Sat, 29 Aug 2026 07:40:12 +0000
Message-ID: <556984.c5461107145@nixpkgs.nixlore.dev>
In-Reply-To: <556984@nixpkgs.nixlore.dev>
References: <556984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556984#issuecomment-5461107145
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 556984`
Commit: [`09f1110def8d7aa3ee9a422b7ea0f66707ea2bd3`](https://github.com/NixOS/nixpkgs/commit/09f1110def8d7aa3ee9a422b7ea0f66707ea2bd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09f1110def8d7aa3ee9a422b7ea0f66707ea2bd3..pull/556984/head))
Merge: [`21657b02098592f3cdf50d76985b0df388e512ff`](https://github.com/NixOS/nixpkgs/commit/21657b02098592f3cdf50d76985b0df388e512ff)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/33220634785/attempts/3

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
