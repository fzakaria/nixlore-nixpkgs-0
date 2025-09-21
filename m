From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.38.1 -> 0.40.1
Date: Sun, 21 Sep 2025 02:54:53 +0000
Message-ID: <442849.c3315456280@nixpkgs.nixlore.dev>
In-Reply-To: <442849@nixpkgs.nixlore.dev>
References: <442849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442849#issuecomment-3315456280
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 ## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442849`
Commit: `3b9b08212a390463388a214e05cfe31042402a55`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.sysdig
- linuxKernel.packages.linux_5_15.sysdig
- linuxKernel.packages.linux_5_4.sysdig
- linuxKernel.packages.linux_6_1.sysdig
- linuxPackages.sysdig (linuxKernel.packages.linux_6_12.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_16.sysdig)
- linuxKernel.packages.linux_6_6.sysdig
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- linuxPackages_xanmod.sysdig (linuxKernel.packages.linux_xanmod.sysdig)
- linuxPackages_xanmod_latest.sysdig (linuxKernel.packages.linux_xanmod_latest.sysdig, linuxPackages_xanmod_stable.sysdig)
- sysdig

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxKernel.packages.linux_5_4.sysdig

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_10.sysdig
- linuxKernel.packages.linux_5_15.sysdig
- linuxKernel.packages.linux_6_1.sysdig
- linuxPackages.sysdig (linuxKernel.packages.linux_6_12.sysdig)
- linuxPackages_latest.sysdig (linuxKernel.packages.linux_6_16.sysdig)
- linuxKernel.packages.linux_6_6.sysdig
- linuxPackages_latest-libre.sysdig (linuxKernel.packages.linux_latest_libre.sysdig)
- linuxPackages-libre.sysdig (linuxKernel.packages.linux_libre.sysdig)
- sysdig

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- sysdig

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- sysdig
