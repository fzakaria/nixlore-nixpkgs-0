From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_12_hardened.dddvb: 0.9.38-pre.6 -> 0.9.40
Date: Sun, 09 Nov 2025 21:53:09 +0000
Message-ID: <428582.r3440384590@nixpkgs.nixlore.dev>
In-Reply-To: <428582@nixpkgs.nixlore.dev>
References: <428582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428582#pullrequestreview-3440384590
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM and fixes builds not marked as broken; ZHF: #457852

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428582`
Commit: `ad568dbd2455f09a2446b0b523cf79052f8054d5`

---
### `x86_64-linux`

  :fast_forward: 5 packages marked as broken and skipped:

- linuxKernel.packages.linux_6_17.dddvb
- linuxKernel.packages.linux_lqx.dddvb
- linuxKernel.packages.linux_xanmod_latest.dddvb
- linuxKernel.packages.linux_xanmod_stable.dddvb
- linuxKernel.packages.linux_zen.dddvb

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.dddvb
- linuxKernel.packages.linux_5_15.dddvb
- linuxKernel.packages.linux_6_1.dddvb
- linuxKernel.packages.linux_6_12.dddvb
- linuxKernel.packages.linux_hardened.dddvb (linuxKernel.packages.linux_6_12_hardened.
dddvb)
- linuxKernel.packages.linux_6_6.dddvb
- linuxKernel.packages.linux_xanmod.dddvb

Reviewed-by: PlasmaPower <PlasmaPower@users.noreply.github.com>
