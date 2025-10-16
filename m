From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lenovo-legion: use unstable update script; build with qt6
Date: Thu, 16 Oct 2025 12:20:24 +0000
Message-ID: <452491.c3410638606@nixpkgs.nixlore.dev>
In-Reply-To: <452491@nixpkgs.nixlore.dev>
References: <452491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452491#issuecomment-3410638606
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452491`
Commit: [`d3f93869f6b396195ddfcef3c5b3751d2161f841`](https://github.com/NixOS/nixpkgs/commit/d3f93869f6b396195ddfcef3c5b3751d2161f841) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3f93869f6b396195ddfcef3c5b3751d2161f841..pull/452491/head))
Merge: [`9115fe39a1362440290ca9ae4af7eec52ef3b6ff`](https://github.com/NixOS/nixpkgs/commit/9115fe39a1362440290ca9ae4af7eec52ef3b6ff)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/18560826804

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- lenovo-legion
- lenovo-legion.dist
- linuxKernel.packages.linux_5_15.lenovo-legion-module
- linuxKernel.packages.linux_6_1.lenovo-legion-module
- linuxPackages.lenovo-legion-module (linuxKernel.packages.linux_6_12.lenovo-legion-module)
- linuxKernel.packages.linux_hardened.lenovo-legion-module (linuxKernel.packages.linux_6_12_hardened.lenovo-legion-module)
- linuxKernel.packages.linux_6_16.lenovo-legion-module
- linuxPackages_latest.lenovo-legion-module (linuxKernel.packages.linux_6_17.lenovo-legion-module)
- linuxKernel.packages.linux_6_6.lenovo-legion-module
- linuxPackages_lqx.lenovo-legion-module (linuxKernel.packages.linux_lqx.lenovo-legion-module)
- linuxPackages_xanmod.lenovo-legion-module (linuxKernel.packages.linux_xanmod.lenovo-legion-module)
- linuxPackages_xanmod_latest.lenovo-legion-module (linuxKernel.packages.linux_xanmod_latest.lenovo-legion-module, linuxPackages_xanmod_stable.lenovo-legion-module)
- linuxPackages_zen.lenovo-legion-module (linuxKernel.packages.linux_zen.lenovo-legion-module)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
