From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2026.1 -> 2026.2
Date: Wed, 01 Jul 2026 00:54:07 +0000
Message-ID: <537210.c4849241956@nixpkgs.nixlore.dev>
In-Reply-To: <537210@nixpkgs.nixlore.dev>
References: <537210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537210#issuecomment-4849241956
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537210 --additional-package nixosTests.systemd-networkd-batadv`
Commit: `eb9d0efb6ed3e67ff1fc8e8284fb8cbeb9e00aeb`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.systemd-networkd-batadv

  :white_check_mark: 13 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_5_10.batman_adv
- linuxKernel.packages.linux_5_15.batman_adv
- linuxKernel.packages.linux_6_1.batman_adv
- linuxKernel.packages.linux_6_12.batman_adv
- linuxPackages.batman_adv (linuxKernel.packages.linux_6_18.batman_adv)
- linuxKernel.packages.linux_6_6.batman_adv
- linuxKernel.packages.linux_7_0.batman_adv
- linuxPackages_latest.batman_adv (linuxKernel.packages.linux_7_1.batman_adv)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv, linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
