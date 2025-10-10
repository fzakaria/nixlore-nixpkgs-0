From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.openafs: Patch for Linux kernel 6.17
Date: Fri, 10 Oct 2025 00:24:35 +0000
Message-ID: <449627.c3387860839@nixpkgs.nixlore.dev>
In-Reply-To: <449627@nixpkgs.nixlore.dev>
References: <449627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449627#issuecomment-3387860839
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449627`
Commit: [`13106b929ad84cce9c6c5d720be0bcef5475b2dd`](https://github.com/NixOS/nixpkgs/commit/13106b929ad84cce9c6c5d720be0bcef5475b2dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13106b929ad84cce9c6c5d720be0bcef5475b2dd..pull/449627/head))
Merge: [`888b32d6f2b7603ef2cdf7159925ab3894840d0b`](https://github.com/NixOS/nixpkgs/commit/888b32d6f2b7603ef2cdf7159925ab3894840d0b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18390719887

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_12.openafs, linuxPackages.openafs_1_8)
- linuxKernel.packages.linux_6_16.openafs (linuxKernel.packages.linux_6_16.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_17.openafs, linuxPackages_latest.openafs_1_8)
- linuxKernel.packages.linux_6_6.openafs (linuxKernel.packages.linux_6_6.openafs_1_8)
- linuxPackages_lqx.openafs (linuxKernel.packages.linux_lqx.openafs, linuxPackages_lqx.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs, linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs, linuxPackages_xanmod_latest.openafs_1_8, linuxPackages_xanmod_stable.openafs, linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_12.openafs, linuxPackages.openafs_1_8)
- linuxKernel.packages.linux_6_16.openafs (linuxKernel.packages.linux_6_16.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_17.openafs, linuxPackages_latest.openafs_1_8)
- linuxKernel.packages.linux_6_6.openafs (linuxKernel.packages.linux_6_6.openafs_1_8)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
