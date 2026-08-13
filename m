From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] free5gc: init; linuxKernel.packages.linux_6_6.gtp5g: init at 0.10.2
Date: Thu, 13 Aug 2026 07:45:59 +0000
Message-ID: <513782.c5277529762@nixpkgs.nixlore.dev>
In-Reply-To: <513782@nixpkgs.nixlore.dev>
References: <513782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513782#issuecomment-5277529762
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 513782`
Commit: [`35fb24fd22cf28342f7321ff1f87af092ac45124`](https://github.com/NixOS/nixpkgs/commit/35fb24fd22cf28342f7321ff1f87af092ac45124) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35fb24fd22cf28342f7321ff1f87af092ac45124..pull/513782/head))
Merge: [`d922661dc94b1741bb358d565b81fe7a7bb99d19`](https://github.com/NixOS/nixpkgs/commit/d922661dc94b1741bb358d565b81fe7a7bb99d19)

Triggered by @felbinger (26925347)
Logs: https://github.com/felbinger/nixpkgs-review-gha/actions/runs/31677768168/attempts/1

---
### `x86_64-linux`
:x: 5 packages failed to build:

- linuxPackages.gtp5g (linuxKernel.packages.linux_6_18.gtp5g)
- linuxPackages_latest.gtp5g (linuxKernel.packages.linux_7_1.gtp5g)
- linuxPackages_xanmod.gtp5g (linuxKernel.packages.linux_xanmod.gtp5g)
- linuxPackages_xanmod_latest.gtp5g (linuxKernel.packages.linux_xanmod_latest.gtp5g, linuxPackages_xanmod_stable.gtp5g)
- linuxPackages_zen.gtp5g (linuxKernel.packages.linux_zen.gtp5g)
:white_check_mark: 19 packages built:

- free5gc-amf
- free5gc-ausf
- free5gc-bsf
- free5gc-chf
- free5gc-n3iwf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-smf
- free5gc-tngf
- free5gc-udm
- free5gc-udr
- free5gc-upf
- linuxKernel.packages.linux_5_10.gtp5g
- linuxKernel.packages.linux_5_15.gtp5g
- linuxKernel.packages.linux_6_1.gtp5g
- linuxKernel.packages.linux_6_12.gtp5g
- linuxKernel.packages.linux_6_6.gtp5g

---
### `aarch64-linux`
:x: 2 packages failed to build:

- linuxPackages.gtp5g (linuxKernel.packages.linux_6_18.gtp5g)
- linuxPackages_latest.gtp5g (linuxKernel.packages.linux_7_1.gtp5g)
:white_check_mark: 19 packages built:

- free5gc-amf
- free5gc-ausf
- free5gc-bsf
- free5gc-chf
- free5gc-n3iwf
- free5gc-nef
- free5gc-nrf
- free5gc-nssf
- free5gc-pcf
- free5gc-smf
- free5gc-tngf
- free5gc-udm
- free5gc-udr
- free5gc-upf
- linuxKernel.packages.linux_5_10.gtp5g
- linuxKernel.packages.linux_5_15.gtp5g
- linuxKernel.packages.linux_6_1.gtp5g
- linuxKernel.packages.linux_6_12.gtp5g
- linuxKernel.packages.linux_6_6.gtp5g

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
