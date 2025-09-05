From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsLLVM.linuxPackages: kernel module fixes
Date: Fri, 05 Sep 2025 17:13:01 +0000
Message-ID: <440075.c3259176689@nixpkgs.nixlore.dev>
In-Reply-To: <440075@nixpkgs.nixlore.dev>
References: <440075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440075#issuecomment-3259176689
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440075`
Commit: `4d5e198649d393dea103ed5aa5786230184b883a`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.ch9344

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_10.ch9344
- linuxKernel.packages.linux_5_15.ch9344
- linuxKernel.packages.linux_6_1.ch9344
- linuxPackages.ch9344 (linuxKernel.packages.linux_6_12.ch9344)
- linuxKernel.packages.linux_hardened.ch9344 (linuxKernel.packages.linux_6_12_hardened.ch9344)
- linuxPackages_latest.ch9344 (linuxKernel.packages.linux_6_16.ch9344)
- linuxKernel.packages.linux_6_6.ch9344
- linuxPackages_latest-libre.ch9344 (linuxKernel.packages.linux_latest_libre.ch9344)
- linuxPackages-libre.ch9344 (linuxKernel.packages.linux_libre.ch9344)
