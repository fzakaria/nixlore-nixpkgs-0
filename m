From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Tue, 25 Nov 2025 07:51:41 +0000
Message-ID: <454660.c3574205809@nixpkgs.nixlore.dev>
In-Reply-To: <454660@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#issuecomment-3574205809
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454660`
Commit: [`7b85e46e822b057fdc0a368cd61713a7fa57314f`](https://github.com/NixOS/nixpkgs/commit/7b85e46e822b057fdc0a368cd61713a7fa57314f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b85e46e822b057fdc0a368cd61713a7fa57314f..pull/454660/head))
Merge: [`b06b6b04299ca60ca674f6b6a40a918c1ea06d5b`](https://github.com/NixOS/nixpkgs/commit/b06b6b04299ca60ca674f6b6a40a918c1ea06d5b)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19661889388

---
### `x86_64-linux`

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
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_6_17.chipsec)
- linuxPackages_latest.chipsec.dist (linuxKernel.packages.linux_6_17.chipsec.dist)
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
