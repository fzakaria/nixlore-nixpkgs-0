From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.liquidtux: fix build
Date: Mon, 23 Feb 2026 09:28:32 +0000
Message-ID: <493245.c3943596067@nixpkgs.nixlore.dev>
In-Reply-To: <493245@nixpkgs.nixlore.dev>
References: <493245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493245#issuecomment-3943596067
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493245](https://github.com/NixOS/nixpkgs/pull/493245)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493245`
Commit: [`b7e0da296d99b6c1dcd0cf705f3c3819f3eaa4f8`](https://github.com/NixOS/nixpkgs/commit/b7e0da296d99b6c1dcd0cf705f3c3819f3eaa4f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7e0da296d99b6c1dcd0cf705f3c3819f3eaa4f8..pull/493245/head))
Merge: [`89593f9fefdd63b0e49c4999abfcd08f98c7ecc4`](https://github.com/NixOS/nixpkgs/commit/89593f9fefdd63b0e49c4999abfcd08f98c7ecc4)

Logs: https://github.com/Nivalux/nixpkgs-review-gha/actions/runs/22298868608

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.liquidtux
- linuxKernel.packages.linux_5_15.liquidtux
- linuxKernel.packages.linux_6_1.liquidtux
- linuxKernel.packages.linux_6_12.liquidtux
- linuxKernel.packages.linux_hardened.liquidtux (linuxKernel.packages.linux_6_12_hardened.liquidtux)
- linuxPackages.liquidtux (linuxKernel.packages.linux_6_18.liquidtux)
- linuxPackages_latest.liquidtux (linuxKernel.packages.linux_6_19.liquidtux)
- linuxKernel.packages.linux_6_6.liquidtux
- linuxPackages_lqx.liquidtux (linuxKernel.packages.linux_lqx.liquidtux)
- linuxPackages_xanmod.liquidtux (linuxKernel.packages.linux_xanmod.liquidtux)
- linuxPackages_xanmod_latest.liquidtux (linuxKernel.packages.linux_xanmod_latest.liquidtux, linuxPackages_xanmod_stable.liquidtux)
- linuxPackages_zen.liquidtux (linuxKernel.packages.linux_zen.liquidtux)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
