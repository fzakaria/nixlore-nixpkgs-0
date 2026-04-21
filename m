From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] virtualbox: 7.2.6 -> 7.2.8
Date: Tue, 21 Apr 2026 23:22:31 +0000
Message-ID: <512148.c4292503619@nixpkgs.nixlore.dev>
In-Reply-To: <512148@nixpkgs.nixlore.dev>
References: <512148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512148#issuecomment-4292503619
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512148 --checkout commit`
Commit: `302e4ca9c4a4bc099abe1202424bbe81240205ab`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 32 packages built:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_19.virtualbox
- linuxKernel.packages.linux_6_19.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_0.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_0.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualbox.modsrc
- virtualboxExtpack
- virtualboxHardened
- virtualboxHardened.modsrc
- virtualboxHeadless
- virtualboxHeadless.modsrc
- virtualboxKvm
- virtualboxWithExtpack
- virtualboxWithExtpack.modsrc
