From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boolector: drop, haskellPackages.sbv: remove boolector
Date: Wed, 04 Nov 2026 05:40:21 +0000
Message-ID: <582986.c6623551258@nixpkgs.nixlore.dev>
In-Reply-To: <582986@nixpkgs.nixlore.dev>
References: <582986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582986#issuecomment-6623551258
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 582986`
Commit: [`cdb8183dc190338931129a81ea4e969f0f77a1f6`](https://github.com/NixOS/nixpkgs/commit/cdb8183dc190338931129a81ea4e969f0f77a1f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdb8183dc190338931129a81ea4e969f0f77a1f6..pull/582986/head))
Merge: [`bc6232bd47f328c6bf60c2a79497fd5e177b3fa6`](https://github.com/NixOS/nixpkgs/commit/bc6232bd47f328c6bf60c2a79497fd5e177b3fa6)

Triggered by @magicquark (198001825)
Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/41778029853/attempts/1

---
### `x86_64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- boolector
:white_check_mark: 4 packages built:

- haskellPackages.grisette
- haskellPackages.sbv
- haskellPackages.crackNum
- haskellPackages.linearEqSolver

---
### `aarch64-linux`
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- boolector
:white_check_mark: 3 packages built:

- haskellPackages.sbv
- haskellPackages.crackNum
- haskellPackages.grisette

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- boolector
:white_check_mark: 4 packages built:

- haskellPackages.crackNum
- haskellPackages.grisette
- haskellPackages.linearEqSolver
- haskellPackages.sbv
