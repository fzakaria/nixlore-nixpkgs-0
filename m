From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: switch to gglluukk's fork
Date: Mon, 06 Jul 2026 21:46:54 +0000
Message-ID: <521901.c4897905665@nixpkgs.nixlore.dev>
In-Reply-To: <521901@nixpkgs.nixlore.dev>
References: <521901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521901#issuecomment-4897905665
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 521901`
Commit: [`55a1797a8e9177f3eb410af063063703e6a5c1f5`](https://github.com/NixOS/nixpkgs/commit/55a1797a8e9177f3eb410af063063703e6a5c1f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55a1797a8e9177f3eb410af063063703e6a5c1f5..pull/521901/head))
Merge: [`3dd8f67731033720f232dd8b15bfc314ce1e428f`](https://github.com/NixOS/nixpkgs/commit/3dd8f67731033720f232dd8b15bfc314ce1e428f)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/28825046549/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
:white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxPackages_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_7_1.rtl8188eus-aircrack)
- linuxPackages_xanmod.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack)
- linuxPackages_xanmod_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod_latest.rtl8188eus-aircrack, linuxPackages_xanmod_stable.rtl8188eus-aircrack)
- linuxPackages_zen.rtl8188eus-aircrack (linuxKernel.packages.linux_zen.rtl8188eus-aircrack)

---
### `aarch64-linux`
:x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
:white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxPackages_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_7_1.rtl8188eus-aircrack)
