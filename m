From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update rtl8188eus aircrack
Date: Fri, 06 Nov 2026 05:13:18 +0000
Message-ID: <583548.c6677525136@nixpkgs.nixlore.dev>
In-Reply-To: <583548@nixpkgs.nixlore.dev>
References: <583548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583548#issuecomment-6677525136
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 583548`
Commit: [`6ece67258c5b0622ba7d5776b92789206053536e`](https://github.com/NixOS/nixpkgs/commit/6ece67258c5b0622ba7d5776b92789206053536e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ece67258c5b0622ba7d5776b92789206053536e..pull/583548/head))
Merge: [`ff249c8b67bb67b82a1a6f5ca8afc083881cce8e`](https://github.com/NixOS/nixpkgs/commit/ff249c8b67bb67b82a1a6f5ca8afc083881cce8e)

Triggered by @nix-julia (149073815)
Logs: https://github.com/nix-julia/nixpkgs-review-gha/actions/runs/42166302780/attempts/1

---
### `x86_64-linux`
:x: 3 packages failed to build:

- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
:white_check_mark: 6 packages built:

- linuxKernel.packages.linux_7_2.rtl8188eus-aircrack
- linuxPackages_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_7_3.rtl8188eus-aircrack)
- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxPackages_xanmod.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack)
- linuxPackages_xanmod_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod_latest.rtl8188eus-aircrack, linuxPackages_xanmod_stable.rtl8188eus-aircrack)
- linuxPackages_zen.rtl8188eus-aircrack (linuxKernel.packages.linux_zen.rtl8188eus-aircrack)

---
### `aarch64-linux`
:x: 3 packages failed to build:

- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
:white_check_mark: 3 packages built:

- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxKernel.packages.linux_7_2.rtl8188eus-aircrack
- linuxPackages_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_7_3.rtl8188eus-aircrack)
