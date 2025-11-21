From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 580.94.10 -> 580.94.11
Date: Fri, 21 Nov 2025 22:49:30 +0000
Message-ID: <463870.c3564892713@nixpkgs.nixlore.dev>
In-Reply-To: <463870@nixpkgs.nixlore.dev>
References: <463870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463870#issuecomment-3564892713
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 463870 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit --skip-package-regex .+_libre.+`
Commit: `5cfe2dde88507fa6c821dfd26daf488acb4b00e8`

---
### `x86_64-linux`

  :white_check_mark: 55 packages built:

- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta)
- linuxPackages.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.bin)
- linuxPackages.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.firmware)
- linuxPackages.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta.lib32)
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.bin)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.firmware)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta.lib32)
- linuxKernel.packages.linux_hardened.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_12_hardened.nvidia_x11_vulkan_beta_open)
- linuxPackages_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta)
- linuxPackages_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta.bin)
- linuxPackages_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_17.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.bin
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.firmware
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta.lib32
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxPackages_lqx.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.bin)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_lqx.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_lqx.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_lqx.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.bin, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.bin)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.firmware, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta.lib32, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta)
- linuxPackages_zen.nvidia_x11_vulkan_beta.bin (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.bin)
- linuxPackages_zen.nvidia_x11_vulkan_beta.firmware (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.firmware)
- linuxPackages_zen.nvidia_x11_vulkan_beta.lib32 (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta.lib32)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
