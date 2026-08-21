From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zenpower: 0.2.0 -> 0.5.0-unstable-2026-01-07, switch to yet another fork
Date: Fri, 21 Aug 2026 23:20:09 +0000
Message-ID: <555172.c5376390130@nixpkgs.nixlore.dev>
In-Reply-To: <555172@nixpkgs.nixlore.dev>
References: <555172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555172#issuecomment-5376390130
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 555172`
Commit: [`571f97f087966245f2a5179ef96f269844a8e6d8`](https://github.com/NixOS/nixpkgs/commit/571f97f087966245f2a5179ef96f269844a8e6d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/571f97f087966245f2a5179ef96f269844a8e6d8..pull/555172/head))
Merge: [`1ddb3f41df35371466a9b5a0ae19ed0cf47acd45`](https://github.com/NixOS/nixpkgs/commit/1ddb3f41df35371466a9b5a0ae19ed0cf47acd45)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/32528753364/attempts/1

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest.zenpower (linuxKernel.packages.linux_7_2.zenpower)

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_10.zenpower
- linuxKernel.packages.linux_5_15.zenpower
- linuxKernel.packages.linux_6_1.zenpower
- linuxKernel.packages.linux_6_12.zenpower
- linuxPackages.zenpower (linuxKernel.packages.linux_6_18.zenpower)
- linuxKernel.packages.linux_6_6.zenpower
- linuxKernel.packages.linux_7_1.zenpower
- linuxPackages_xanmod.zenpower (linuxKernel.packages.linux_xanmod.zenpower)
- linuxPackages_xanmod_latest.zenpower (linuxKernel.packages.linux_xanmod_latest.zenpower, linuxPackages_xanmod_stable.zenpower)
- linuxPackages_zen.zenpower (linuxKernel.packages.linux_zen.zenpower)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
