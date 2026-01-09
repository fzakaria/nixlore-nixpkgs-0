From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.chipsec: 1.13.17 -> 1.13.19
Date: Fri, 09 Jan 2026 06:35:21 +0000
Message-ID: <469502.c3727422932@nixpkgs.nixlore.dev>
In-Reply-To: <469502@nixpkgs.nixlore.dev>
References: <469502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469502#issuecomment-3727422932
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#469502](https://github.com/NixOS/nixpkgs/pull/469502)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469502`
Commit: [`239bb7bde9b055e39cbce4bbf33f68e969b6959a`](https://github.com/NixOS/nixpkgs/commit/239bb7bde9b055e39cbce4bbf33f68e969b6959a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/239bb7bde9b055e39cbce4bbf33f68e969b6959a..pull/469502/head))
Merge: [`9fe70cf75cafa1314a432fd6b9336ec69e86061f`](https://github.com/NixOS/nixpkgs/commit/9fe70cf75cafa1314a432fd6b9336ec69e86061f)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/20843190580

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_6_17.chipsec

  :white_check_mark: 24 packages built:

- chipsec
- chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec.dist
- linuxPackages.chipsec (linuxKernel.packages.linux_6_12.chipsec)
- linuxPackages.chipsec.dist (linuxKernel.packages.linux_6_12.chipsec.dist)
- linuxKernel.packages.linux_hardened.chipsec (linuxKernel.packages.linux_6_12_hardened.chipsec)
- linuxKernel.packages.linux_hardened.chipsec.dist (linuxKernel.packages.linux_6_12_hardened.chipsec.dist)
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_6_18.chipsec)
- linuxPackages_latest.chipsec.dist (linuxKernel.packages.linux_6_18.chipsec.dist)
- linuxKernel.packages.linux_6_6.chipsec
- linuxKernel.packages.linux_6_6.chipsec.dist
- linuxPackages_lqx.chipsec (linuxKernel.packages.linux_lqx.chipsec)
- linuxPackages_lqx.chipsec.dist (linuxKernel.packages.linux_lqx.chipsec.dist)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist, linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- chipsec
- chipsec.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- chipsec
- chipsec.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- chipsec
- chipsec.dist
