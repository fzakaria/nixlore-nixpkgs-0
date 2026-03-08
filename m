From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_19.virtualbox: fix build
Date: Sun, 08 Mar 2026 19:24:51 +0000
Message-ID: <497995.c4019828755@nixpkgs.nixlore.dev>
In-Reply-To: <497995@nixpkgs.nixlore.dev>
References: <497995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497995#issuecomment-4019828755
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497995`
Commit: [`64beae588722f53e9aaa984b85ecbbb5c8e32aa0`](https://github.com/NixOS/nixpkgs/commit/64beae588722f53e9aaa984b85ecbbb5c8e32aa0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64beae588722f53e9aaa984b85ecbbb5c8e32aa0..pull/497995/head))
Merge: [`994d29762ef3fc38a371fc4fa2bcb6033d11f6af`](https://github.com/NixOS/nixpkgs/commit/994d29762ef3fc38a371fc4fa2bcb6033d11f6af)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/22827958142

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.virtualbox
- linuxKernel.packages.linux_5_15.virtualbox
- linuxKernel.packages.linux_6_1.virtualbox
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_hardened.virtualbox (linuxKernel.packages.linux_6_12_hardened.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_6_19.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_lqx.virtualbox (linuxKernel.packages.linux_lqx.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
