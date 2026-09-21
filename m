From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 26.05] linuxPackages.evdi: 1.14.15 -> 1.15.1
Date: Mon, 21 Sep 2026 18:21:12 +0000
Message-ID: <565617.c5765389395@nixpkgs.nixlore.dev>
In-Reply-To: <565617@nixpkgs.nixlore.dev>
References: <565617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565617#issuecomment-5765389395
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 565617`
Commit: [`7ab8216164104a05683db8721a1f186384708f18`](https://github.com/NixOS/nixpkgs/commit/7ab8216164104a05683db8721a1f186384708f18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ab8216164104a05683db8721a1f186384708f18..pull/565617/head))
Merge: [`72d1d12d7b778ede78c2c6d00bb251fad0d906a3`](https://github.com/NixOS/nixpkgs/commit/72d1d12d7b778ede78c2c6d00bb251fad0d906a3)

Logs: https://github.com/JuliusFreudenberger/nixpkgs-review-gha/actions/runs/35636439196/attempts/2

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_10.evdi
- linuxKernel.packages.linux_5_15.evdi
- linuxKernel.packages.linux_6_1.evdi
- linuxKernel.packages.linux_6_12.evdi
- linuxPackages.evdi (linuxKernel.packages.linux_6_18.evdi)
- linuxKernel.packages.linux_6_6.evdi
- linuxPackages_latest.evdi (linuxKernel.packages.linux_7_2.evdi)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_latest.evdi, linuxPackages_xanmod_stable.evdi)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.evdi
- linuxKernel.packages.linux_5_15.evdi
- linuxKernel.packages.linux_6_1.evdi
- linuxKernel.packages.linux_6_12.evdi
- linuxPackages.evdi (linuxKernel.packages.linux_6_18.evdi)
- linuxKernel.packages.linux_6_6.evdi
- linuxPackages_latest.evdi (linuxKernel.packages.linux_7_2.evdi)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
