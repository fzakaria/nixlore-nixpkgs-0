From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] bcachefs-tools: 1.38.6 -> 1.38.8; linuxPackages.bcachefs: build with rust support, support kernel 7.2
Date: Sat, 04 Jul 2026 15:21:45 +0000
Message-ID: <538366.c4882702029@nixpkgs.nixlore.dev>
In-Reply-To: <538366@nixpkgs.nixlore.dev>
References: <538366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538366#issuecomment-4882702029
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538366 --additional-package linuxPackages_testing.bcachefs`
Commit: `6bdb6c023f7085627c7e8f03a248f178a078a585`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- bcachefs-tools
- calamares
- calamares-nixos
- gparted-full
- kdePackages.kpmcore
- kdePackages.partitionmanager
- linuxPackages.bcachefs (linuxKernel.packages.linux_6_18.bcachefs)
- linuxKernel.packages.linux_7_0.bcachefs
- linuxPackages_latest.bcachefs (linuxKernel.packages.linux_7_1.bcachefs)
- linuxPackages_xanmod.bcachefs (linuxKernel.packages.linux_xanmod.bcachefs)
- linuxPackages_xanmod_latest.bcachefs (linuxKernel.packages.linux_xanmod_latest.bcachefs, linuxPackages_xanmod_stable.bcachefs)
- linuxPackages_zen.bcachefs (linuxKernel.packages.linux_zen.bcachefs)
- linuxPackages_testing.bcachefs
