From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.shufflecake: use wrapped gcc compiler
Date: Tue, 04 Nov 2025 21:54:23 +0000
Message-ID: <458585.c3488144159@nixpkgs.nixlore.dev>
In-Reply-To: <458585@nixpkgs.nixlore.dev>
References: <458585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458585#issuecomment-3488144159
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `4d63ecabd35c4e2fbcc1f7b9d89917e22f2ea45b`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.shufflecake
- linuxKernel.packages.linux_5_10.shufflecake.bin
- linuxKernel.packages.linux_5_15.shufflecake
- linuxKernel.packages.linux_5_15.shufflecake.bin

  :x: 8 packages failed to build:

- linuxKernel.packages.linux_6_17.shufflecake
- linuxKernel.packages.linux_6_17.shufflecake.bin
- linuxKernel.packages.linux_lqx.shufflecake
- linuxKernel.packages.linux_lqx.shufflecake.bin
- linuxKernel.packages.linux_xanmod_latest.shufflecake (linuxKernel.packages.linux_xanmod_stable.shufflecake)
- linuxKernel.packages.linux_xanmod_latest.shufflecake.bin (linuxKernel.packages.linux_xanmod_stable.shufflecake.bin)
- linuxKernel.packages.linux_zen.shufflecake
- linuxKernel.packages.linux_zen.shufflecake.bin

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_6_1.shufflecake
- linuxKernel.packages.linux_6_1.shufflecake.bin
- linuxKernel.packages.linux_6_12.shufflecake
- linuxKernel.packages.linux_6_12.shufflecake.bin
- linuxKernel.packages.linux_hardened.shufflecake (linuxKernel.packages.linux_6_12_hardened.shufflecake)
- linuxKernel.packages.linux_hardened.shufflecake.bin (linuxKernel.packages.linux_6_12_hardened.shufflecake.bin)
- linuxKernel.packages.linux_6_6.shufflecake
- linuxKernel.packages.linux_6_6.shufflecake.bin
- linuxKernel.packages.linux_xanmod.shufflecake
- linuxKernel.packages.linux_xanmod.shufflecake.bin
