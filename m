From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.openafs: Patch for Linux kernel 6.16
Date: Sat, 09 Aug 2025 21:46:01 +0000
Message-ID: <430219.c3172115907@nixpkgs.nixlore.dev>
In-Reply-To: <430219@nixpkgs.nixlore.dev>
References: <430219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430219#issuecomment-3172115907
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430219`

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/16853197929

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.openafs (linuxKernel.packages.linux_latest_libre.openafs, linuxPackages_latest-libre.openafs_1_8)
- linuxPackages-libre.openafs (linuxKernel.packages.linux_libre.openafs, linuxPackages-libre.openafs_1_8)

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_12.openafs, linuxPackages.openafs_1_8)
- linuxKernel.packages.linux_6_15.openafs (linuxKernel.packages.linux_6_15.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_16.openafs, linuxPackages_latest.openafs_1_8)
- linuxKernel.packages.linux_6_6.openafs (linuxKernel.packages.linux_6_6.openafs_1_8)
- linuxPackages_lqx.openafs (linuxKernel.packages.linux_lqx.openafs, linuxPackages_lqx.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs, linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs, linuxPackages_xanmod_latest.openafs_1_8, linuxPackages_xanmod_stable.openafs, linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_4.openafs (linuxKernel.packages.linux_5_4.openafs_1_8)
- linuxPackages_latest-libre.openafs (linuxKernel.packages.linux_latest_libre.openafs, linuxPackages_latest-libre.openafs_1_8)
- linuxPackages-libre.openafs (linuxKernel.packages.linux_libre.openafs, linuxPackages-libre.openafs_1_8)

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.openafs (linuxKernel.packages.linux_5_10.openafs_1_8)
- linuxKernel.packages.linux_5_15.openafs (linuxKernel.packages.linux_5_15.openafs_1_8)
- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_12.openafs, linuxPackages.openafs_1_8)
- linuxKernel.packages.linux_6_15.openafs (linuxKernel.packages.linux_6_15.openafs_1_8)
- linuxPackages_latest.openafs (linuxKernel.packages.linux_6_16.openafs, linuxPackages_latest.openafs_1_8)
- linuxKernel.packages.linux_6_6.openafs (linuxKernel.packages.linux_6_6.openafs_1_8)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
