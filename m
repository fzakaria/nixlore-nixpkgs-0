From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] linuxPackages.tp_smapi: install module through modules_install
Date: Fri, 04 Dec 2026 20:14:36 +0000
Message-ID: <597163.c7423022553@nixpkgs.nixlore.dev>
In-Reply-To: <597163@nixpkgs.nixlore.dev>
References: <597163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597163#issuecomment-7423022553
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597163`
Commit: [`554e3a2e7ff82e6fe68a10ee60c8026c09a75977`](https://github.com/NixOS/nixpkgs/commit/554e3a2e7ff82e6fe68a10ee60c8026c09a75977) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/554e3a2e7ff82e6fe68a10ee60c8026c09a75977..pull/597163/head))
Merge: [`695552c1354aa5bd4b9768334bdd556df08ad09e`](https://github.com/NixOS/nixpkgs/commit/695552c1354aa5bd4b9768334bdd556df08ad09e)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/47416105358/attempts/1

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- linuxPackages.tp_smapi (linuxKernel.packages.linux_6_18.tp_smapi)
- linuxKernel.packages.linux_6_1.tp_smapi
- linuxKernel.packages.linux_6_6.tp_smapi
- linuxPackages_xanmod.tp_smapi (linuxKernel.packages.linux_xanmod.tp_smapi)
- linuxKernel.packages.linux_6_12.tp_smapi
- linuxPackages_xanmod_latest.tp_smapi (linuxKernel.packages.linux_xanmod_latest.tp_smapi, linuxPackages_xanmod_stable.tp_smapi)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)
- linuxPackages_latest.tp_smapi (linuxKernel.packages.linux_7_3.tp_smapi)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
