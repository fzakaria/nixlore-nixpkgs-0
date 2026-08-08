From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: actually pass list to lib.optionals
Date: Sat, 08 Aug 2026 03:48:23 +0000
Message-ID: <550369.c5224358629@nixpkgs.nixlore.dev>
In-Reply-To: <550369@nixpkgs.nixlore.dev>
References: <550369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550369#issuecomment-5224358629
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 550369`
Commit: [`898676ea44e7750ba9650d7785b3c989d811f1b0`](https://github.com/NixOS/nixpkgs/commit/898676ea44e7750ba9650d7785b3c989d811f1b0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/898676ea44e7750ba9650d7785b3c989d811f1b0..pull/550369/head))
Merge: [`75a054307c74502c0dec7c231357f200026255ae`](https://github.com/NixOS/nixpkgs/commit/75a054307c74502c0dec7c231357f200026255ae)

Triggered by @TomaSajt (62384384)
Logs: https://github.com/TomaSajt/nixpkgs-review-gha/actions/runs/31234562938/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- koboldcpp
:white_check_mark: 2 packages built:

- digikam
- tests.config-nix-unit

---
### `aarch64-linux`
:x: 1 package failed to build:

- koboldcpp
:white_check_mark: 2 packages built:

- digikam
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- imager
- koboldcpp
- tests.config-nix-unit
