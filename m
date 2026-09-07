From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.openrazer: 3.12.3 -> 3.12.4
Date: Mon, 07 Sep 2026 02:43:20 +0000
Message-ID: <560750.c5564306682@nixpkgs.nixlore.dev>
In-Reply-To: <560750@nixpkgs.nixlore.dev>
References: <560750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560750#issuecomment-5564306682
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 560750`
Commit: [`58560e51338c820f05ef3b12500a37c461d47d19`](https://github.com/NixOS/nixpkgs/commit/58560e51338c820f05ef3b12500a37c461d47d19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58560e51338c820f05ef3b12500a37c461d47d19..pull/560750/head))
Merge: [`6fc474e4f365039c8118e6325576ceeb56dfdd9b`](https://github.com/NixOS/nixpkgs/commit/6fc474e4f365039c8118e6325576ceeb56dfdd9b)

Triggered by @alejo7797 (17302493)
Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/34076933295/attempts/1

---
### `x86_64-linux`
:white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.openrazer
- linuxKernel.packages.linux_5_15.openrazer
- linuxKernel.packages.linux_6_1.openrazer
- linuxKernel.packages.linux_6_12.openrazer
- linuxPackages.openrazer (linuxKernel.packages.linux_6_18.openrazer)
- linuxKernel.packages.linux_6_6.openrazer
- linuxKernel.packages.linux_7_1.openrazer
- linuxPackages_latest.openrazer (linuxKernel.packages.linux_7_2.openrazer)
- linuxPackages_xanmod.openrazer (linuxKernel.packages.linux_xanmod.openrazer)
- linuxPackages_xanmod_latest.openrazer (linuxKernel.packages.linux_xanmod_latest.openrazer, linuxPackages_xanmod_stable.openrazer)
- linuxPackages_zen.openrazer (linuxKernel.packages.linux_zen.openrazer)
- openrazer-daemon (python313Packages.openrazer-daemon)
- polychromatic
- python313Packages.openrazer
- python314Packages.openrazer
- python314Packages.openrazer-daemon
- razer-cli

---
### `aarch64-linux`
:white_check_mark: 14 packages built:

- linuxKernel.packages.linux_5_10.openrazer
- linuxKernel.packages.linux_5_15.openrazer
- linuxKernel.packages.linux_6_1.openrazer
- linuxKernel.packages.linux_6_12.openrazer
- linuxPackages.openrazer (linuxKernel.packages.linux_6_18.openrazer)
- linuxKernel.packages.linux_6_6.openrazer
- linuxKernel.packages.linux_7_1.openrazer
- linuxPackages_latest.openrazer (linuxKernel.packages.linux_7_2.openrazer)
- openrazer-daemon (python313Packages.openrazer-daemon)
- polychromatic
- python313Packages.openrazer
- python314Packages.openrazer
- python314Packages.openrazer-daemon
- razer-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
