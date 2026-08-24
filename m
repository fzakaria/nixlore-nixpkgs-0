From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] virtualbox: 7.2.14 -> 7.2.16
Date: Mon, 24 Aug 2026 08:53:50 +0000
Message-ID: <555603.c5392876876@nixpkgs.nixlore.dev>
In-Reply-To: <555603@nixpkgs.nixlore.dev>
References: <555603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555603#issuecomment-5392876876
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 555603`
Commit: [`c89d6507cb834d691d11f4708d22e23608d61856`](https://github.com/NixOS/nixpkgs/commit/c89d6507cb834d691d11f4708d22e23608d61856) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c89d6507cb834d691d11f4708d22e23608d61856..pull/555603/head))
Merge: [`28bb1ace85676bbb740da2d2ad6dac40f110b9f1`](https://github.com/NixOS/nixpkgs/commit/28bb1ace85676bbb740da2d2ad6dac40f110b9f1)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/32691009514/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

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
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_7_1.virtualbox
- linuxKernel.packages.linux_7_1.virtualboxGuestAdditions
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_2.virtualbox)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_2.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- virtualboxHeadless
- virtualboxKvm
- virtualboxWithExtpack

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxKernel.packages.linux_7_1.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_2.virtualboxGuestAdditions)
