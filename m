From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tp_smapi: patch strncpy
Date: Sat, 26 Sep 2026 17:50:39 +0000
Message-ID: <565825.c5848476143@nixpkgs.nixlore.dev>
In-Reply-To: <565825@nixpkgs.nixlore.dev>
References: <565825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565825#issuecomment-5848476143
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565825`
Commit: [`eaa852d22399a81f1c1f8560af7e21ade58fecf4`](https://github.com/NixOS/nixpkgs/commit/eaa852d22399a81f1c1f8560af7e21ade58fecf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eaa852d22399a81f1c1f8560af7e21ade58fecf4..pull/565825/head))
Merge: [`399c80575fa1ad1ffa56d008d4ee0da8a6622e04`](https://github.com/NixOS/nixpkgs/commit/399c80575fa1ad1ffa56d008d4ee0da8a6622e04)

Triggered by @ArtifyCZ (57506608)
Logs: https://github.com/ArtifyCZ/nixpkgs-review-gha/actions/runs/36260301543/attempts/1

---
### `x86_64-linux`
:white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_10.tp_smapi
- linuxKernel.packages.linux_6_1.tp_smapi
- linuxKernel.packages.linux_5_15.tp_smapi
- linuxKernel.packages.linux_6_6.tp_smapi
- linuxPackages.tp_smapi (linuxKernel.packages.linux_6_18.tp_smapi)
- linuxKernel.packages.linux_6_12.tp_smapi
- linuxPackages_xanmod.tp_smapi (linuxKernel.packages.linux_xanmod.tp_smapi)
- linuxPackages_latest.tp_smapi (linuxKernel.packages.linux_7_2.tp_smapi)
- linuxPackages_xanmod_latest.tp_smapi (linuxKernel.packages.linux_xanmod_latest.tp_smapi, linuxPackages_xanmod_stable.tp_smapi)
- linuxPackages_zen.tp_smapi (linuxKernel.packages.linux_zen.tp_smapi)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
