From: "staslyakhov" <staslyakhov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.13.20 -> 2.0.8
Date: Sat, 04 Jul 2026 22:43:24 +0000
Message-ID: <512244.c4884035268@nixpkgs.nixlore.dev>
In-Reply-To: <512244@nixpkgs.nixlore.dev>
References: <512244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512244#issuecomment-4884035268
X-GitHub-Login: staslyakhov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#512244](https://github.com/NixOS/nixpkgs/pull/512244)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 512244`
Commit: [`33f33233b15c551b703ebb61f7a1210c39867db0`](https://github.com/NixOS/nixpkgs/commit/33f33233b15c551b703ebb61f7a1210c39867db0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33f33233b15c551b703ebb61f7a1210c39867db0..pull/512244/head))
Merge: [`2e3b16909f891f951013accd4db7972eb14f79d2`](https://github.com/NixOS/nixpkgs/commit/2e3b16909f891f951013accd4db7972eb14f79d2)

Logs: https://github.com/staslyakhov/nixpkgs-review-gha/actions/runs/28349834960/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- chipsec
- chipsec1
- linuxKernel.packages.linux_5_10.chipsec
- linuxKernel.packages.linux_5_10.chipsec1
- linuxKernel.packages.linux_5_15.chipsec
- linuxKernel.packages.linux_5_15.chipsec1
- linuxKernel.packages.linux_6_1.chipsec
- linuxKernel.packages.linux_6_1.chipsec1
- linuxKernel.packages.linux_6_12.chipsec
- linuxKernel.packages.linux_6_12.chipsec1
- linuxPackages.chipsec (linuxKernel.packages.linux_6_18.chipsec)
- linuxPackages.chipsec1 (linuxKernel.packages.linux_6_18.chipsec1)
- linuxKernel.packages.linux_6_6.chipsec
- linuxKernel.packages.linux_6_6.chipsec1
- linuxKernel.packages.linux_7_0.chipsec
- linuxKernel.packages.linux_7_0.chipsec1
- linuxPackages_latest.chipsec (linuxKernel.packages.linux_7_1.chipsec)
- linuxPackages_latest.chipsec1 (linuxKernel.packages.linux_7_1.chipsec1)
- linuxPackages_xanmod.chipsec (linuxKernel.packages.linux_xanmod.chipsec)
- linuxPackages_xanmod.chipsec1 (linuxKernel.packages.linux_xanmod.chipsec1)
- linuxPackages_xanmod_latest.chipsec (linuxKernel.packages.linux_xanmod_latest.chipsec, linuxPackages_xanmod_stable.chipsec)
- linuxPackages_xanmod_latest.chipsec1 (linuxKernel.packages.linux_xanmod_latest.chipsec1, linuxPackages_xanmod_stable.chipsec1)
- linuxPackages_zen.chipsec (linuxKernel.packages.linux_zen.chipsec)
- linuxPackages_zen.chipsec1 (linuxKernel.packages.linux_zen.chipsec1)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- chipsec
- chipsec1

Command: `nixpkgs-review pr 512244 --build-arg="-j1"`
Commit: [`33f33233b15c551b703ebb61f7a1210c39867db0`](https://github.com/NixOS/nixpkgs/commit/33f33233b15c551b703ebb61f7a1210c39867db0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33f33233b15c551b703ebb61f7a1210c39867db0..pull/512244/head))
Merge: [`2e3b16909f891f951013accd4db7972eb14f79d2`](https://github.com/NixOS/nixpkgs/commit/2e3b16909f891f951013accd4db7972eb14f79d2)

Logs: https://github.com/staslyakhov/nixpkgs-review-gha/actions/runs/28349858195/attempts/1

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- chipsec
- chipsec1

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- chipsec
- chipsec1
