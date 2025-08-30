From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] linuxPackages.rtw88: 0-unstable-2025-05-08 -> 0-unstable-2025-08-09
Date: Sat, 30 Aug 2025 17:47:56 +0000
Message-ID: <438661.c3239425999@nixpkgs.nixlore.dev>
In-Reply-To: <438661@nixpkgs.nixlore.dev>
References: <438661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438661#issuecomment-3239425999
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#438661](https://github.com/NixOS/nixpkgs/pull/438661)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438661`
Commit: [`85e2a8bcb9fd1433b3f0a91cb6a57bae6ef99758`](https://github.com/NixOS/nixpkgs/commit/85e2a8bcb9fd1433b3f0a91cb6a57bae6ef99758) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85e2a8bcb9fd1433b3f0a91cb6a57bae6ef99758..pull/438661/head))
Merge: [`f901000b61263ba62b1eb3c40e8c3618c8e52bcd`](https://github.com/NixOS/nixpkgs/commit/f901000b61263ba62b1eb3c40e8c3618c8e52bcd)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17345980246

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages_latest-libre.rtw88 (linuxKernel.packages.linux_latest_libre.rtw88)
- linuxPackages-libre.rtw88 (linuxKernel.packages.linux_libre.rtw88)

  :white_check_mark: 17 packages built:

- linuxKernel.packages.linux_5_10.rtw88
- linuxPackages_5_10_hardened.rtw88 (linuxKernel.packages.linux_5_10_hardened.rtw88)
- linuxKernel.packages.linux_5_15.rtw88
- linuxPackages_5_15_hardened.rtw88 (linuxKernel.packages.linux_5_15_hardened.rtw88)
- linuxKernel.packages.linux_5_4.rtw88
- linuxKernel.packages.linux_6_1.rtw88
- linuxPackages.rtw88 (linuxKernel.packages.linux_6_12.rtw88)
- linuxPackages_hardened.rtw88 (linuxPackages_6_12_hardened.rtw88)
- linuxKernel.packages.linux_6_15.rtw88
- linuxPackages_latest.rtw88 (linuxKernel.packages.linux_6_16.rtw88)
- linuxPackages_6_1_hardened.rtw88 (linuxKernel.packages.linux_6_1_hardened.rtw88)
- linuxKernel.packages.linux_6_6.rtw88
- linuxPackages_6_6_hardened.rtw88 (linuxKernel.packages.linux_6_6_hardened.rtw88)
- linuxPackages_lqx.rtw88 (linuxKernel.packages.linux_lqx.rtw88)
- linuxPackages_xanmod.rtw88 (linuxKernel.packages.linux_xanmod.rtw88)
- linuxPackages_xanmod_latest.rtw88 (linuxKernel.packages.linux_xanmod_latest.rtw88, linuxPackages_xanmod_stable.rtw88)
- linuxPackages_zen.rtw88 (linuxKernel.packages.linux_zen.rtw88)

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- linuxKernel.packages.linux_5_4.rtw88
- linuxPackages_latest-libre.rtw88 (linuxKernel.packages.linux_latest_libre.rtw88)
- linuxPackages-libre.rtw88 (linuxKernel.packages.linux_libre.rtw88)

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.rtw88
- linuxPackages_5_10_hardened.rtw88 (linuxKernel.packages.linux_5_10_hardened.rtw88)
- linuxKernel.packages.linux_5_15.rtw88
- linuxPackages_5_15_hardened.rtw88 (linuxKernel.packages.linux_5_15_hardened.rtw88)
- linuxKernel.packages.linux_6_1.rtw88
- linuxPackages.rtw88 (linuxKernel.packages.linux_6_12.rtw88)
- linuxPackages_hardened.rtw88 (linuxPackages_6_12_hardened.rtw88)
- linuxKernel.packages.linux_6_15.rtw88
- linuxPackages_latest.rtw88 (linuxKernel.packages.linux_6_16.rtw88)
- linuxPackages_6_1_hardened.rtw88 (linuxKernel.packages.linux_6_1_hardened.rtw88)
- linuxKernel.packages.linux_6_6.rtw88
- linuxPackages_6_6_hardened.rtw88 (linuxKernel.packages.linux_6_6_hardened.rtw88)
