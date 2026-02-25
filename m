From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2025.5 -> 2026.0
Date: Wed, 25 Feb 2026 10:06:13 +0000
Message-ID: <493960.c3958155118@nixpkgs.nixlore.dev>
In-Reply-To: <493960@nixpkgs.nixlore.dev>
References: <493960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493960#issuecomment-3958155118
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493960 --additional-package nixosTests.systemd-networkd-batadv`
Commit: `ade63b8b0ba51ab1aa73db8386467de6dc65e64e`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.systemd-networkd-batadv

  :white_check_mark: 14 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_5_10.batman_adv
- linuxKernel.packages.linux_5_15.batman_adv
- linuxKernel.packages.linux_6_1.batman_adv
- linuxKernel.packages.linux_6_12.batman_adv
- linuxKernel.packages.linux_hardened.batman_adv (linuxKernel.packages.linux_6_12_hardened.batman_adv)
- linuxPackages.batman_adv (linuxKernel.packages.linux_6_18.batman_adv)
- linuxPackages_latest.batman_adv (linuxKernel.packages.linux_6_19.batman_adv)
- linuxKernel.packages.linux_6_6.batman_adv
- linuxPackages_lqx.batman_adv (linuxKernel.packages.linux_lqx.batman_adv)
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv, linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
