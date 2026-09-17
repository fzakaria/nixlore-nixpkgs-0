From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.2.16 -> 7.2.18
Date: Thu, 17 Sep 2026 15:02:29 +0000
Message-ID: <564143.c5716567229@nixpkgs.nixlore.dev>
In-Reply-To: <564143@nixpkgs.nixlore.dev>
References: <564143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564143#issuecomment-5716567229
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 564143`
Commit: [`debbb23b3b2a35da3f210c104ab7f0254e4bf1c5`](https://github.com/NixOS/nixpkgs/commit/debbb23b3b2a35da3f210c104ab7f0254e4bf1c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/debbb23b3b2a35da3f210c104ab7f0254e4bf1c5..pull/564143/head))
Merge: [`9e5e977c04ba4d3b6452c5ebf574c4671cbc90af`](https://github.com/NixOS/nixpkgs/commit/9e5e977c04ba4d3b6452c5ebf574c4671cbc90af)

Triggered by @Prince213 (25235514)
Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/35212027898/attempts/1

---
### `x86_64-linux`
:white_check_mark: 26 packages built:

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
:white_check_mark: 6 packages built:

- linuxKernel.packages.linux_5_15.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_2.virtualboxGuestAdditions)
