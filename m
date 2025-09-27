From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tt-kmd: 2.3.0 -> 2.4.1
Date: Sat, 27 Sep 2025 03:29:41 +0000
Message-ID: <446524.c3341109950@nixpkgs.nixlore.dev>
In-Reply-To: <446524@nixpkgs.nixlore.dev>
References: <446524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446524#issuecomment-3341109950
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446524`
Commit: `df60683060dab4530620eb51225b6850a02d7ed6`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.tt-kmd

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_10.tt-kmd
- linuxKernel.packages.linux_5_15.tt-kmd
- linuxKernel.packages.linux_6_1.tt-kmd
- linuxPackages.tt-kmd (linuxKernel.packages.linux_6_12.tt-kmd)
- linuxKernel.packages.linux_hardened.tt-kmd (linuxKernel.packages.linux_6_12_hardened.tt-kmd)
- linuxPackages_latest.tt-kmd (linuxKernel.packages.linux_6_16.tt-kmd)
- linuxKernel.packages.linux_6_6.tt-kmd
- linuxPackages_latest-libre.tt-kmd (linuxKernel.packages.linux_latest_libre.tt-kmd)
- linuxPackages-libre.tt-kmd (linuxKernel.packages.linux_libre.tt-kmd)
