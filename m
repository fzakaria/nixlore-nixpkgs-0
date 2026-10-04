From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tp_smapi: patch strncpy
Date: Sun, 04 Oct 2026 19:23:00 +0000
Message-ID: <565825.c5983530837@nixpkgs.nixlore.dev>
In-Reply-To: <565825@nixpkgs.nixlore.dev>
References: <565825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565825#issuecomment-5983530837
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 565825`
Commit: [`9d917ede31ef834b6792608bd7e12c77bb24006e`](https://github.com/NixOS/nixpkgs/commit/9d917ede31ef834b6792608bd7e12c77bb24006e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d917ede31ef834b6792608bd7e12c77bb24006e..pull/565825/head))
Merge: [`33a79b0ab3a7343206c49c555c0a3e5c6bffb3fc`](https://github.com/NixOS/nixpkgs/commit/33a79b0ab3a7343206c49c555c0a3e5c6bffb3fc)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/37227838214/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_15.tp_smapi
- linuxKernel.packages.linux_6_1.tp_smapi
- linuxKernel.packages.linux_5_10.tp_smapi
- linuxKernel.packages.linux_6_6.tp_smapi
- linuxKernel.packages.linux_6_12.tp_smapi
- linuxPackages_latest.tp_smapi (linuxKernel.packages.linux_7_2.tp_smapi)
- linuxPackages.tp_smapi (linuxKernel.packages.linux_6_18.tp_smapi)
- linuxPackages_xanmod_stable.tp_smapi (linuxKernel.packages.linux_xanmod_latest.tp_smapi, linuxPackages_xanmod_latest.tp_smapi)
- linuxPackages_xanmod.tp_smapi (linuxKernel.packages.linux_xanmod.tp_smapi)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
