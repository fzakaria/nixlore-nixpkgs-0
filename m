From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] linuxPackages.efa: add entry to linux-kernels
Date: Sat, 28 Nov 2026 21:56:00 +0000
Message-ID: <594718.c7246377293@nixpkgs.nixlore.dev>
In-Reply-To: <594718@nixpkgs.nixlore.dev>
References: <594718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594718#issuecomment-7246377293
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594718 --tests`
Commit: `8dfc7bf36f009c6380067b666a4cfdce50c84b29`

---
### `x86_64-linux`

  ✅ 10 packages built:

- linuxKernel.packages.linux_6_1.efa
- linuxPackages_xanmod.efa (linuxKernel.packages.linux_xanmod.efa)
- linuxPackages_zen.efa (linuxKernel.packages.linux_zen.efa)
- linuxPackages_xanmod_stable.efa (linuxKernel.packages.linux_xanmod_latest.efa, linuxKernel.packages.linux_xanmod_stable.efa, linuxPackages_xanmod_latest.efa)
- linuxPackages.efa (linuxKernel.packages.linux_6_18.efa)
- linuxKernel.packages.linux_5_15.efa
- linuxPackages_latest.efa (linuxKernel.packages.linux_7_3.efa)
- linuxKernel.packages.linux_5_10.efa
- linuxKernel.packages.linux_6_12.efa
- linuxKernel.packages.linux_6_6.efa

---
### `aarch64-linux`

  ✅ 7 packages built:

- linuxKernel.packages.linux_5_10.efa
- linuxKernel.packages.linux_5_15.efa
- linuxKernel.packages.linux_6_6.efa
- linuxPackages.efa (linuxKernel.packages.linux_6_18.efa)
- linuxPackages_latest.efa (linuxKernel.packages.linux_7_3.efa)
- linuxKernel.packages.linux_6_1.efa
- linuxKernel.packages.linux_6_12.efa
