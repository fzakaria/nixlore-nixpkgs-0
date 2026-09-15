From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualboxGuestAdditions: less CI builds
Date: Tue, 15 Sep 2026 07:03:22 +0000
Message-ID: <556390.c5676170758@nixpkgs.nixlore.dev>
In-Reply-To: <556390@nixpkgs.nixlore.dev>
References: <556390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556390#issuecomment-5676170758
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556390`
Commit: `f8c929b219df956762df0559aa8f8b5ae9a6e93b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions

  ✅ 9 packages built:

- linuxKernel.packages.linux_5_10.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_2.virtualboxGuestAdditions)
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_stable.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
