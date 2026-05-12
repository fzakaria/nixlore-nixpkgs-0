From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.ntfs: init at 0-unstable-2026-05-20, nixos/ntfs: add option to use new NTFS(NTFSPLUS) module
Date: Tue, 12 May 2026 16:51:06 +0000
Message-ID: <519075.c4432816217@nixpkgs.nixlore.dev>
In-Reply-To: <519075@nixpkgs.nixlore.dev>
References: <519075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519075#issuecomment-4432816217
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519075`
Commit: [`7b36df1223eb82067e6acefea5a3bf18ecf1d727`](https://github.com/NixOS/nixpkgs/commit/7b36df1223eb82067e6acefea5a3bf18ecf1d727) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b36df1223eb82067e6acefea5a3bf18ecf1d727..pull/519075/head))
Merge: [`e3766841e55cfa43635258240896666dc7f9db4a`](https://github.com/NixOS/nixpkgs/commit/e3766841e55cfa43635258240896666dc7f9db4a)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/25748819112

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_1.ntfs
- linuxKernel.packages.linux_6_12.ntfs
- linuxPackages.ntfs (linuxKernel.packages.linux_6_18.ntfs)
- linuxKernel.packages.linux_6_6.ntfs
- linuxPackages_latest.ntfs (linuxKernel.packages.linux_7_0.ntfs)
- linuxPackages_xanmod.ntfs (linuxKernel.packages.linux_xanmod.ntfs)
- linuxPackages_xanmod_latest.ntfs (linuxKernel.packages.linux_xanmod_latest.ntfs, linuxPackages_xanmod_stable.ntfs)
- linuxPackages_zen.ntfs (linuxKernel.packages.linux_zen.ntfs)

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_1.ntfs
- linuxKernel.packages.linux_6_12.ntfs
- linuxPackages.ntfs (linuxKernel.packages.linux_6_18.ntfs)
- linuxKernel.packages.linux_6_6.ntfs
- linuxPackages_latest.ntfs (linuxKernel.packages.linux_7_0.ntfs)
