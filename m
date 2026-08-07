From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.09 -> 595.44.16
Date: Fri, 07 Aug 2026 22:21:20 +0000
Message-ID: <549218.c5222733604@nixpkgs.nixlore.dev>
In-Reply-To: <549218@nixpkgs.nixlore.dev>
References: <549218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549218#issuecomment-5222733604
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 549218`
Commit: [`ba2ab8c5b4abc31234f3714fa0d0572c4ade2a74`](https://github.com/NixOS/nixpkgs/commit/ba2ab8c5b4abc31234f3714fa0d0572c4ade2a74) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba2ab8c5b4abc31234f3714fa0d0572c4ade2a74..pull/549218/head))
Merge: [`121623f2f1ab71f1dd96f52f1ca8772725c7f9d4`](https://github.com/NixOS/nixpkgs/commit/121623f2f1ab71f1dd96f52f1ca8772725c7f9d4)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/31207170314/attempts/1

---
### `x86_64-linux`
:white_check_mark: 12 packages built:

- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta, linuxPackages_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod.nvidia_x11_vulkan_beta, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta, linuxPackages_zen.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_7_1.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod.nvidia_x11_vulkan_beta_open)
- linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_vulkan_beta_open, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta_open)
- linuxPackages_zen.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta_open)
- tests.config-nix-unit

---
### `aarch64-linux`
:white_check_mark: 9 packages built:

- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta, linuxPackages_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod.nvidia_x11_vulkan_beta, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta, linuxPackages_zen.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_5_10.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_5_15.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta_open
- linuxKernel.packages.linux_6_12.nvidia_x11_vulkan_beta_open
- linuxPackages.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_6_18.nvidia_x11_vulkan_beta_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_vulkan_beta_open
- linuxPackages_latest.nvidia_x11_vulkan_beta_open (linuxKernel.packages.linux_7_1.nvidia_x11_vulkan_beta_open)
- tests.config-nix-unit

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- tests.config-nix-unit
