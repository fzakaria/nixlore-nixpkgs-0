From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: avoid rebuilding for extpack; fix VBoxVolInfo and VBoxDxVk
Date: Wed, 28 Oct 2026 16:20:44 +0000
Message-ID: <579213.c6474444318@nixpkgs.nixlore.dev>
In-Reply-To: <579213@nixpkgs.nixlore.dev>
References: <579213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579213#issuecomment-6474444318
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 579213`
Commit: [`b6130c4e63b52d3b896f7389d9aa4dbf4975f079`](https://github.com/NixOS/nixpkgs/commit/b6130c4e63b52d3b896f7389d9aa4dbf4975f079) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6130c4e63b52d3b896f7389d9aa4dbf4975f079..pull/579213/head))
Merge: [`607f5ea5f0d58d41105a6ac8d8ad9bc722e2f6d2`](https://github.com/NixOS/nixpkgs/commit/607f5ea5f0d58d41105a6ac8d8ad9bc722e2f6d2)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/40701014051/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 14 packages built:

- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_6.virtualbox
- linuxKernel.packages.linux_7_2.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_3.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxKernel.packages.linux_6_12.virtualbox
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxKvm
- virtualboxWithExtpack
