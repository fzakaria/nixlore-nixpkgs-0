From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-init: 0.3.4 -> 0.3.6
Date: Fri, 15 May 2026 17:22:46 +0000
Message-ID: <520289.c4461830489@nixpkgs.nixlore.dev>
In-Reply-To: <520289@nixpkgs.nixlore.dev>
References: <520289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520289#issuecomment-4461830489
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520289`
Commit: [`5994f16902054969827d17db2081c219e85529ed`](https://github.com/NixOS/nixpkgs/commit/5994f16902054969827d17db2081c219e85529ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5994f16902054969827d17db2081c219e85529ed..pull/520289/head))
Merge: [`6fabb29f8862f7c75b185d7ed26d60465b1a895d`](https://github.com/NixOS/nixpkgs/commit/6fabb29f8862f7c75b185d7ed26d60465b1a895d)

Logs: https://github.com/drupol/nixpkgs-review-gha/actions/runs/25922114587

---
### `x86_64-linux`

  :x: 1 package failed to build:

- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)

  :white_check_mark: 3 packages built:

- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- nix-init

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)

  :white_check_mark: 3 packages built:

- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- nix-init

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- lixPackageSets.git.nix-init
- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)

  :white_check_mark: 1 package built:

- nix-init

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- lixPackageSets.latest.nix-init (lixPackageSets.lix_2_95.nix-init)

  :white_check_mark: 3 packages built:

- lixPackageSets.git.nix-init
- lixPackageSets.stable.nix-init (lixPackageSets.lix_2_94.nix-init)
- nix-init
