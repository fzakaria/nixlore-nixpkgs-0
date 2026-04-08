From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batman-adv: 2026.0 -> 2026.1
Date: Wed, 08 Apr 2026 21:25:28 +0000
Message-ID: <508040.c4209770339@nixpkgs.nixlore.dev>
In-Reply-To: <508040@nixpkgs.nixlore.dev>
References: <508040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508040#issuecomment-4209770339
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508040 --additional-package nixosTests.systemd-networkd-batadv`
Commit: `f1422919651904ea83ab3299307b5c306498394c`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.systemd-networkd-batadv

  :white_check_mark: 12 packages built:

- alfred
- batctl
- linuxKernel.packages.linux_5_10.batman_adv
- linuxKernel.packages.linux_5_15.batman_adv
- linuxKernel.packages.linux_6_1.batman_adv
- linuxKernel.packages.linux_6_12.batman_adv
- linuxPackages.batman_adv (linuxKernel.packages.linux_6_18.batman_adv)
- linuxPackages_latest.batman_adv (linuxKernel.packages.linux_6_19.batman_adv)
- linuxKernel.packages.linux_6_6.batman_adv
- linuxPackages_xanmod.batman_adv (linuxKernel.packages.linux_xanmod.batman_adv)
- linuxPackages_xanmod_latest.batman_adv (linuxKernel.packages.linux_xanmod_latest.batman_adv, linuxPackages_xanmod_stable.batman_adv)
- linuxPackages_zen.batman_adv (linuxKernel.packages.linux_zen.batman_adv)
