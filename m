From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] virtualbox: 7.2.18 -> 7.2.20
Date: Tue, 06 Oct 2026 11:28:14 +0000
Message-ID: <570842.c6015278558@nixpkgs.nixlore.dev>
In-Reply-To: <570842@nixpkgs.nixlore.dev>
References: <570842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570842#issuecomment-6015278558
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570842`
Commit: `e3842bd63366ed0da051d9524bc2f9e57967a87d`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 26 packages built:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_2.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_2.virtualboxGuestAdditions)
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxPackages_xanmod_stable.virtualbox, linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxKernel.packages.linux_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_6_1.virtualbox
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- linuxKernel.packages.linux_5_15.virtualbox
- virtualboxExtpack
- virtualboxWithExtpack
- virtualboxKvm
