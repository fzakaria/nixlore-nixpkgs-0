From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hpuefi-mod: fix build
Date: Mon, 23 Feb 2026 08:38:34 +0000
Message-ID: <493240.c3943372757@nixpkgs.nixlore.dev>
In-Reply-To: <493240@nixpkgs.nixlore.dev>
References: <493240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493240#issuecomment-3943372757
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#493240](https://github.com/NixOS/nixpkgs/pull/493240)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493240`
Commit: [`e1b090a65c6926d62049d9fa0901ab4bbb5070c3`](https://github.com/NixOS/nixpkgs/commit/e1b090a65c6926d62049d9fa0901ab4bbb5070c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1b090a65c6926d62049d9fa0901ab4bbb5070c3..pull/493240/head))
Merge: [`22afdf1fc05ea157187734fb18d99c446b467781`](https://github.com/NixOS/nixpkgs/commit/22afdf1fc05ea157187734fb18d99c446b467781)

Logs: https://github.com/Nivalux/nixpkgs-review-gha/actions/runs/22298429983

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.hpuefi-mod
- linuxKernel.packages.linux_5_15.hpuefi-mod
- linuxKernel.packages.linux_6_1.hpuefi-mod
- linuxKernel.packages.linux_6_12.hpuefi-mod
- linuxKernel.packages.linux_hardened.hpuefi-mod (linuxKernel.packages.linux_6_12_hardened.hpuefi-mod)
- linuxPackages.hpuefi-mod (linuxKernel.packages.linux_6_18.hpuefi-mod)
- linuxPackages_latest.hpuefi-mod (linuxKernel.packages.linux_6_19.hpuefi-mod)
- linuxKernel.packages.linux_6_6.hpuefi-mod
- linuxPackages_lqx.hpuefi-mod (linuxKernel.packages.linux_lqx.hpuefi-mod)
- linuxPackages_xanmod.hpuefi-mod (linuxKernel.packages.linux_xanmod.hpuefi-mod)
- linuxPackages_xanmod_latest.hpuefi-mod (linuxKernel.packages.linux_xanmod_latest.hpuefi-mod, linuxPackages_xanmod_stable.hpuefi-mod)
- linuxPackages_zen.hpuefi-mod (linuxKernel.packages.linux_zen.hpuefi-mod)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
