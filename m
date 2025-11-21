From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.r8168: fix build on linux 5.10
Date: Fri, 21 Nov 2025 06:07:39 +0000
Message-ID: <463647.c3561536566@nixpkgs.nixlore.dev>
In-Reply-To: <463647@nixpkgs.nixlore.dev>
References: <463647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463647#issuecomment-3561536566
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463647`
Commit: [`f459e56201addcf02091528948e172fb453d7fb0`](https://github.com/NixOS/nixpkgs/commit/f459e56201addcf02091528948e172fb453d7fb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f459e56201addcf02091528948e172fb453d7fb0..pull/463647/head))
Merge: [`ad50f2f4d21ef3aa81dfa38d087b4112a4280391`](https://github.com/NixOS/nixpkgs/commit/ad50f2f4d21ef3aa81dfa38d087b4112a4280391)

Logs: https://github.com/magicquark/nixpkgs-review-gha/actions/runs/19561557811

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.r8168
- linuxKernel.packages.linux_5_15.r8168
- linuxKernel.packages.linux_6_1.r8168
- linuxPackages.r8168 (linuxKernel.packages.linux_6_12.r8168)
- linuxKernel.packages.linux_hardened.r8168 (linuxKernel.packages.linux_6_12_hardened.r8168)
- linuxKernel.packages.linux_6_6.r8168
- linuxPackages_xanmod.r8168 (linuxKernel.packages.linux_xanmod.r8168)

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_5_10.r8168
- linuxKernel.packages.linux_5_15.r8168
- linuxKernel.packages.linux_6_1.r8168
- linuxPackages.r8168 (linuxKernel.packages.linux_6_12.r8168)
- linuxKernel.packages.linux_hardened.r8168 (linuxKernel.packages.linux_6_12_hardened.r8168)
- linuxKernel.packages.linux_6_6.r8168
