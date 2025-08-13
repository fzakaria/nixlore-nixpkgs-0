From: "grimmauld-bot" <grimmauld-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] opensnitch: 1.7.1 -> 1.7.2
Date: Wed, 13 Aug 2025 10:02:03 +0000
Message-ID: <433331.c3183101011@nixpkgs.nixlore.dev>
In-Reply-To: <433331@nixpkgs.nixlore.dev>
References: <433331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433331#issuecomment-3183101011
X-GitHub-Login: grimmauld-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 433331`
Commit: `13100b889d72db4187b7ca538807560c3c31939e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.opensnitch-ebpf (linuxKernel.packages.linux_latest_libre.opensnitch-ebpf)
- linuxPackages-libre.opensnitch-ebpf (linuxKernel.packages.linux_libre.opensnitch-ebpf)

  :white_check_mark: 19 packages built:

- linuxKernel.packages.linux_5_10.opensnitch-ebpf
- linuxPackages_5_10_hardened.opensnitch-ebpf (linuxKernel.packages.linux_5_10_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_5_15.opensnitch-ebpf
- linuxPackages_5_15_hardened.opensnitch-ebpf (linuxKernel.packages.linux_5_15_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_6_1.opensnitch-ebpf
- linuxPackages.opensnitch-ebpf (linuxKernel.packages.linux_6_12.opensnitch-ebpf)
- linuxPackages_hardened.opensnitch-ebpf (linuxPackages_6_12_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_6_15.opensnitch-ebpf
- linuxPackages_latest.opensnitch-ebpf (linuxKernel.packages.linux_6_16.opensnitch-ebpf)
- linuxPackages_6_1_hardened.opensnitch-ebpf (linuxKernel.packages.linux_6_1_hardened.opensnitch-ebpf)
- linuxKernel.packages.linux_6_6.opensnitch-ebpf
- linuxPackages_6_6_hardened.opensnitch-ebpf (linuxKernel.packages.linux_6_6_hardened.opensnitch-ebpf)
- linuxPackages_lqx.opensnitch-ebpf (linuxKernel.packages.linux_lqx.opensnitch-ebpf)
- linuxPackages_xanmod.opensnitch-ebpf (linuxKernel.packages.linux_xanmod.opensnitch-ebpf)
- linuxPackages_xanmod_latest.opensnitch-ebpf (linuxKernel.packages.linux_xanmod_latest.opensnitch-ebpf, linuxPackages_xanmod_stable.opensnitch-ebpf)
- linuxPackages_zen.opensnitch-ebpf (linuxKernel.packages.linux_zen.opensnitch-ebpf)
- opensnitch
- opensnitch-ui
- opensnitch-ui.dist
