From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.lkrg: fix build with linux 7.2
Date: Tue, 29 Sep 2026 21:09:20 +0000
Message-ID: <568376.c5898944149@nixpkgs.nixlore.dev>
In-Reply-To: <568376@nixpkgs.nixlore.dev>
References: <568376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568376#issuecomment-5898944149
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 568376`
Commit: [`7b0613b3eb0798c866db5c37ebc84b193ac5353e`](https://github.com/NixOS/nixpkgs/commit/7b0613b3eb0798c866db5c37ebc84b193ac5353e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b0613b3eb0798c866db5c37ebc84b193ac5353e..pull/568376/head))
Merge: [`58db7d1ef09343ca6caa5c4381f857f5482e84a3`](https://github.com/NixOS/nixpkgs/commit/58db7d1ef09343ca6caa5c4381f857f5482e84a3)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/36630491493/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_6_1.lkrg
- linuxKernel.packages.linux_5_10.lkrg
- linuxKernel.packages.linux_5_15.lkrg
- linuxKernel.packages.linux_6_6.lkrg
- linuxPackages_latest.lkrg (linuxKernel.packages.linux_7_2.lkrg)
- linuxKernel.packages.linux_6_12.lkrg
- linuxPackages.lkrg (linuxKernel.packages.linux_6_18.lkrg)
- linuxPackages_xanmod.lkrg (linuxKernel.packages.linux_xanmod.lkrg)
- linuxPackages_xanmod_latest.lkrg (linuxKernel.packages.linux_xanmod_latest.lkrg, linuxPackages_xanmod_stable.lkrg)
- linuxPackages_zen.lkrg (linuxKernel.packages.linux_zen.lkrg)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_15.lkrg
- linuxKernel.packages.linux_6_1.lkrg
- linuxKernel.packages.linux_5_10.lkrg
- linuxKernel.packages.linux_6_6.lkrg
- linuxPackages_latest.lkrg (linuxKernel.packages.linux_7_2.lkrg)
- linuxKernel.packages.linux_6_12.lkrg
- linuxPackages.lkrg (linuxKernel.packages.linux_6_18.lkrg)

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
