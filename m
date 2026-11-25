From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ena: fix build with linux 6.1
Date: Wed, 25 Nov 2026 12:46:53 +0000
Message-ID: <592963.c7162846763@nixpkgs.nixlore.dev>
In-Reply-To: <592963@nixpkgs.nixlore.dev>
References: <592963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592963#issuecomment-7162846763
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592963`
Commit: [`1a5c11a90e0fe335825e1275b2c141cf64c9d165`](https://github.com/NixOS/nixpkgs/commit/1a5c11a90e0fe335825e1275b2c141cf64c9d165) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a5c11a90e0fe335825e1275b2c141cf64c9d165..pull/592963/head))
Merge: [`f94de2507584938cfaf6de8942d4ab17c39b4d14`](https://github.com/NixOS/nixpkgs/commit/f94de2507584938cfaf6de8942d4ab17c39b4d14)

Triggered by @LorenzBischof (1837725)
Logs: https://github.com/LorenzBischof/nixpkgs-review-gha/actions/runs/45590693977/attempts/1

---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_1.ena
- linuxKernel.packages.linux_6_6.ena
- linuxPackages_latest.ena (linuxKernel.packages.linux_7_3.ena)
- linuxKernel.packages.linux_6_12.ena
- linuxPackages_xanmod.ena (linuxKernel.packages.linux_xanmod.ena)
- linuxPackages_xanmod_stable.ena (linuxKernel.packages.linux_xanmod_latest.ena, linuxPackages_xanmod_latest.ena)
- linuxPackages.ena (linuxKernel.packages.linux_6_18.ena)
- linuxPackages_zen.ena (linuxKernel.packages.linux_zen.ena)

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- linuxKernel.packages.linux_6_12.ena
- linuxKernel.packages.linux_6_1.ena
- linuxPackages.ena (linuxKernel.packages.linux_6_18.ena)
- linuxPackages_latest.ena (linuxKernel.packages.linux_7_3.ena)
- linuxKernel.packages.linux_6_6.ena
