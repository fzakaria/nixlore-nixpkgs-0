From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: disable autologs by default
Date: Tue, 02 Dec 2025 06:52:53 +0000
Message-ID: <466799.c3600469881@nixpkgs.nixlore.dev>
In-Reply-To: <466799@nixpkgs.nixlore.dev>
References: <466799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466799#issuecomment-3600469881
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466799`
Commit: [`d8fc71bf33b80bb1806ac346dc7968497b65df0b`](https://github.com/NixOS/nixpkgs/commit/d8fc71bf33b80bb1806ac346dc7968497b65df0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8fc71bf33b80bb1806ac346dc7968497b65df0b..pull/466799/head))
Merge: [`e806364c1ea4a256840e4e52fe7a7118de4b5fed`](https://github.com/NixOS/nixpkgs/commit/e806364c1ea4a256840e4e52fe7a7118de4b5fed)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/19849587244

---
### `x86_64-linux`

  :white_check_mark: 26 packages built:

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
- linuxKernel.packages.linux_6_17.chipsec
- linuxKernel.packages.linux_6_17.chipsec.dist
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
