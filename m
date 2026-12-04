From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zfs_unstable: 2.4.4 -> 2.4.5
Date: Fri, 04 Dec 2026 09:58:42 +0000
Message-ID: <597435.c7408072614@nixpkgs.nixlore.dev>
In-Reply-To: <597435@nixpkgs.nixlore.dev>
References: <597435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597435#issuecomment-7408072614
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597435`
Commit: [`0f27409446eb5a381442131fdc43e1e4dac39c6a`](https://github.com/NixOS/nixpkgs/commit/0f27409446eb5a381442131fdc43e1e4dac39c6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f27409446eb5a381442131fdc43e1e4dac39c6a..pull/597435/head))
Merge: [`08d97decf68105d3078e7bb6fbe5689fa21c63a8`](https://github.com/NixOS/nixpkgs/commit/08d97decf68105d3078e7bb6fbe5689fa21c63a8)

Triggered by @n0099 (13030387)
Logs: https://github.com/n0099/nixpkgs-review-gha/actions/runs/47307873987/attempts/1

---
### `x86_64-linux`
:white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_10.zfs_unstable
- linuxKernel.packages.linux_6_1.zfs_unstable
- linuxKernel.packages.linux_5_15.zfs_unstable
- linuxKernel.packages.linux_6_6.zfs_unstable
- linuxPackages.zfs_unstable (linuxKernel.packages.linux_6_18.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_unstable
- linuxPackages_latest.zfs_unstable (linuxKernel.packages.linux_7_3.zfs_unstable)
- linuxPackages_xanmod.zfs_unstable (linuxKernel.packages.linux_xanmod.zfs_unstable)
- linuxPackages_xanmod_latest.zfs_unstable (linuxKernel.packages.linux_xanmod_latest.zfs_unstable, linuxPackages_xanmod_stable.zfs_unstable)
- linuxPackages_zen.zfs_unstable (linuxKernel.packages.linux_zen.zfs_unstable)
- zfs_unstable

---
### `aarch64-linux`
:white_check_mark: 8 packages built:

- linuxKernel.packages.linux_5_15.zfs_unstable
- linuxKernel.packages.linux_6_1.zfs_unstable
- linuxKernel.packages.linux_5_10.zfs_unstable
- linuxPackages.zfs_unstable (linuxKernel.packages.linux_6_18.zfs_unstable)
- linuxKernel.packages.linux_6_6.zfs_unstable
- linuxPackages_latest.zfs_unstable (linuxKernel.packages.linux_7_3.zfs_unstable)
- linuxKernel.packages.linux_6_12.zfs_unstable
- zfs_unstable
