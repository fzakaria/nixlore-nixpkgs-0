From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convoyeur: init at 0.1.1
Date: Thu, 26 Mar 2026 23:57:01 +0000
Message-ID: <499017.c4139095034@nixpkgs.nixlore.dev>
In-Reply-To: <499017@nixpkgs.nixlore.dev>
References: <499017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499017#issuecomment-4139095034
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499017`
Commit: [`fe9ae53f0dbfd49b9378028257277db51267fba7`](https://github.com/NixOS/nixpkgs/commit/fe9ae53f0dbfd49b9378028257277db51267fba7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe9ae53f0dbfd49b9378028257277db51267fba7..pull/499017/head))
Merge: [`a2c0195b73969b43f874543452ca6b1dc4bd2d7d`](https://github.com/NixOS/nixpkgs/commit/a2c0195b73969b43f874543452ca6b1dc4bd2d7d)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23621137763

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 9 packages built:

- convoyeur
- extra-container
- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.lix_2_93.nix-init
- nix-init
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- tests.lib-tests

  :white_check_mark: 8 packages built:

- convoyeur
- extra-container
- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.lix_2_93.nix-init
- nix-init
- nixos-container
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lixPackageSets.git.nix-init

  :white_check_mark: 6 packages built:

- convoyeur
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_94.nix-init, lixPackageSets.stable.nix-init)
- lixPackageSets.lix_2_93.nix-init
- nix-init
- nixpkgs-manual
- tests.lib-tests
