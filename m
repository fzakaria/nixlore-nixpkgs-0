From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.13.20 -> 2.0.8
Date: Wed, 22 Apr 2026 04:01:11 +0000
Message-ID: <512244.c4293412733@nixpkgs.nixlore.dev>
In-Reply-To: <512244@nixpkgs.nixlore.dev>
References: <512244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512244#issuecomment-4293412733
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512244`
Commit: [`6b7339c0ceb86c3c2108de0a92c69cde2f23c355`](https://github.com/NixOS/nixpkgs/commit/6b7339c0ceb86c3c2108de0a92c69cde2f23c355) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b7339c0ceb86c3c2108de0a92c69cde2f23c355..pull/512244/head))
Merge: [`3f134e862ca79fc0af0c80ae3bf4ecf47362188e`](https://github.com/NixOS/nixpkgs/commit/3f134e862ca79fc0af0c80ae3bf4ecf47362188e)

Logs: https://github.com/staslyakhov/nixpkgs-review-gha/actions/runs/24758799099

---
### `x86_64-linux`

  :white_check_mark: 48 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec.dist
- linuxKernel.packages.linux_5_10.chipsec1
- linuxKernel.packages.linux_5_10.chipsec1.dist
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec.dist
- linuxKernel.packages.linux_5_15.chipsec1
- linuxKernel.packages.linux_5_15.chipsec1.dist
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec.dist
- linuxKernel.packages.linux_6_1.chipsec1
- linuxKernel.packages.linux_6_1.chipsec1.dist
- linuxKernel.packages.linux_6_12.chipsec
- linuxKernel.packages.linux_6_12.chipsec.dist
- linuxKernel.packages.linux_6_12.chipsec1
- linuxKernel.packages.linux_6_12.chipsec1.dist
- linuxPackages.chipsec (linuxKernel.packages.linux_6_18.chipsec)
- linuxPackages.chipsec.dist (linuxKernel.packages.linux_6_18.chipsec.dist)
- linuxPackages.chipsec1 (linuxKernel.packages.linux_6_18.chipsec1)
- linuxPackages.chipsec1.dist (linuxKernel.packages.linux_6_18.chipsec1.dist)
- linuxKernel.packages.linux_6_19.chipsec
- linuxKernel.packages.linux_6_19.chipsec.dist
- linuxKernel.packages.linux_6_19.chipsec1
- linuxKernel.packages.linux_6_19.chipsec1.dist
- linuxKernel.packages.linux_6_6.chipsec
- linuxKernel.packages.linux_6_6.chipsec.dist
- linuxKernel.packages.linux_6_6.chipsec1
- linuxKernel.packages.linux_6_6.chipsec1.dist
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_7_0.chipsec)
- linuxPackages_latest.chipsec.dist (linuxKernel.packages.linux_7_0.chipsec.dist)
- linuxPackages_latest.chipsec1 (linuxKernel.packages.linux_7_0.chipsec1)
- linuxPackages_latest.chipsec1.dist (linuxKernel.packages.linux_7_0.chipsec1.dist)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec.dist (linuxKernel.packages.linux_xanmod.chipsec.dist)
- linuxPackages_xanmod.chipsec1 (linuxKernel.packages.linux_xanmod.chipsec1)
- linuxPackages_xanmod.chipsec1.dist (linuxKernel.packages.linux_xanmod.chipsec1.dist)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec.dist (linuxKernel.packages.linux_xanmod_latest.chipsec.dist, linuxPackages_xanmod_stable.chipsec.dist)
- linuxPackages_xanmod_latest.chipsec1 (linuxKernel.packages.linux_xanmod_latest.chipsec1, linuxPackages_xanmod_stable.chipsec1)
- linuxPackages_xanmod_latest.chipsec1.dist (linuxKernel.packages.linux_xanmod_latest.chipsec1.dist, linuxPackages_xanmod_stable.chipsec1.dist)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec.dist (linuxKernel.packages.linux_zen.chipsec.dist)
- linuxPackages_zen.chipsec1 (linuxKernel.packages.linux_zen.chipsec1)
- linuxPackages_zen.chipsec1.dist (linuxKernel.packages.linux_zen.chipsec1.dist)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512244 --build-arg="-j1"`
Commit: [`6b7339c0ceb86c3c2108de0a92c69cde2f23c355`](https://github.com/NixOS/nixpkgs/commit/6b7339c0ceb86c3c2108de0a92c69cde2f23c355) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b7339c0ceb86c3c2108de0a92c69cde2f23c355..pull/512244/head))
Merge: [`3f134e862ca79fc0af0c80ae3bf4ecf47362188e`](https://github.com/NixOS/nixpkgs/commit/3f134e862ca79fc0af0c80ae3bf4ecf47362188e)

Logs: https://github.com/staslyakhov/nixpkgs-review-gha/actions/runs/24758832549

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- chipsec
- chipsec.dist
- chipsec1
- chipsec1.dist
