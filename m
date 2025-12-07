From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rtl88x2bu: unstable-2025-05-29 -> unstable-2025-12-4
Date: Sun, 07 Dec 2025 17:11:52 +0000
Message-ID: <467938.c3622572070@nixpkgs.nixlore.dev>
In-Reply-To: <467938@nixpkgs.nixlore.dev>
References: <467938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467938#issuecomment-3622572070
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467938`
Commit: [`868b45cc51ef0da7485ddf563682904b22ca7df3`](https://github.com/NixOS/nixpkgs/commit/868b45cc51ef0da7485ddf563682904b22ca7df3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/868b45cc51ef0da7485ddf563682904b22ca7df3..pull/467938/head))
Merge: [`32449c4a8a6dc5a49c013ec3af32f68b45372957`](https://github.com/NixOS/nixpkgs/commit/32449c4a8a6dc5a49c013ec3af32f68b45372957)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20004753063

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.rtl88x2bu

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_5_15.rtl88x2bu
- linuxKernel.packages.linux_6_1.rtl88x2bu
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_6_12.rtl88x2bu)
- linuxKernel.packages.linux_hardened.rtl88x2bu (linuxKernel.packages.linux_6_12_hardened.rtl88x2bu)
- linuxKernel.packages.linux_6_17.rtl88x2bu
- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_6_18.rtl88x2bu)
- linuxKernel.packages.linux_6_6.rtl88x2bu
- linuxPackages_lqx.rtl88x2bu (linuxKernel.packages.linux_lqx.rtl88x2bu)
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod_latest.rtl88x2bu (linuxKernel.packages.linux_xanmod_latest.rtl88x2bu, linuxPackages_xanmod_stable.rtl88x2bu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_10.rtl88x2bu

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_15.rtl88x2bu
- linuxKernel.packages.linux_6_1.rtl88x2bu
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_6_12.rtl88x2bu)
- linuxKernel.packages.linux_hardened.rtl88x2bu (linuxKernel.packages.linux_6_12_hardened.rtl88x2bu)
- linuxKernel.packages.linux_6_17.rtl88x2bu
- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_6_18.rtl88x2bu)
- linuxKernel.packages.linux_6_6.rtl88x2bu
