From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 7.2.20 -> 7.2.22
Date: Wed, 21 Oct 2026 06:25:00 +0000
Message-ID: <576700.c6309564107@nixpkgs.nixlore.dev>
In-Reply-To: <576700@nixpkgs.nixlore.dev>
References: <576700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576700#issuecomment-6309564107
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576700`
Commit: `2289b4bf3b6209bc4a3b575f507f912934ee82fc`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- virtualboxKvm

  ✅ 23 packages built:

- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_7_2.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_3.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_3.virtualbox)
- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_stable.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxKernel.packages.linux_7_2.virtualbox
- linuxPackages_xanmod_stable.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_latest.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
