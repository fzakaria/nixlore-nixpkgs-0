From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] linuxPackages.xone: 0.3.1 -> 0.3.5
Date: Sat, 02 Aug 2025 11:16:37 +0000
Message-ID: <430338.c3146443694@nixpkgs.nixlore.dev>
In-Reply-To: <430338@nixpkgs.nixlore.dev>
References: <430338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430338#issuecomment-3146443694
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430338`
Commit: `9118030b79cba7a9e7e89c7776cc6ff5c90412f3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.xone (linuxKernel.packages.linux_latest_libre.xone)
- linuxPackages-libre.xone (linuxKernel.packages.linux_libre.xone)

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_6_1.xone
- linuxPackages.xone (linuxKernel.packages.linux_6_12.xone)
- linuxPackages_hardened.xone (linuxPackages_6_12_hardened.xone)
- linuxKernel.packages.linux_6_15.xone
- linuxPackages_latest.xone (linuxKernel.packages.linux_6_16.xone)
- linuxPackages_6_1_hardened.xone (linuxKernel.packages.linux_6_1_hardened.xone)
- linuxKernel.packages.linux_6_6.xone
- linuxPackages_6_6_hardened.xone (linuxKernel.packages.linux_6_6_hardened.xone)
- linuxPackages_lqx.xone (linuxKernel.packages.linux_lqx.xone)
- linuxPackages_xanmod.xone (linuxKernel.packages.linux_xanmod.xone)
- linuxPackages_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_latest.xone, linuxPackages_xanmod_stable.xone)
- linuxPackages_zen.xone (linuxKernel.packages.linux_zen.xone)
