From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tp_smapi: patch strncpy
Date: Fri, 25 Sep 2026 14:29:47 +0000
Message-ID: <565825.c5834096956@nixpkgs.nixlore.dev>
In-Reply-To: <565825@nixpkgs.nixlore.dev>
References: <565825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565825#issuecomment-5834096956
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 565825`
Commit: [`e582f74f8a82380cfb8ac01848f9c0d8c97a9d63`](https://github.com/NixOS/nixpkgs/commit/e582f74f8a82380cfb8ac01848f9c0d8c97a9d63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e582f74f8a82380cfb8ac01848f9c0d8c97a9d63..pull/565825/head))
Merge: [`2da37ed323566a99c2214b40587db11ef9437ab9`](https://github.com/NixOS/nixpkgs/commit/2da37ed323566a99c2214b40587db11ef9437ab9)

Triggered by @ArtifyCZ (57506608)
Logs: https://github.com/ArtifyCZ/nixpkgs-review-gha/actions/runs/36147505853/attempts/1

---
### `x86_64-linux`
:fast_forward: 8 packages marked as broken and skipped:

- linuxKernel.packages.linux_7_2.tp_smapi
- linuxKernel.packages.linux_xanmod_latest.tp_smapi
- linuxKernel.packages.linux_xanmod_stable.tp_smapi
- linuxKernel.packages.linux_zen.tp_smapi
- linuxPackages_latest.tp_smapi
- linuxPackages_xanmod_latest.tp_smapi
- linuxPackages_xanmod_stable.tp_smapi
- linuxPackages_zen.tp_smapi

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
