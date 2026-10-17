From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 26.03 -> 26.07
Date: Sat, 17 Oct 2026 17:57:49 +0000
Message-ID: <574412.c6238145765@nixpkgs.nixlore.dev>
In-Reply-To: <574412@nixpkgs.nixlore.dev>
References: <574412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574412#issuecomment-6238145765
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574412`
Commit: [`d9ef79394cb20125c4f58ea7711d73d6e804486f`](https://github.com/NixOS/nixpkgs/commit/d9ef79394cb20125c4f58ea7711d73d6e804486f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9ef79394cb20125c4f58ea7711d73d6e804486f..pull/574412/head))
Merge: [`a80083ff434fd56cf2aeda0712ebead86743964b`](https://github.com/NixOS/nixpkgs/commit/a80083ff434fd56cf2aeda0712ebead86743964b)

Triggered by @stepbrobd (81826728)
Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/39048142932/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- openvswitch-dpdk
:white_check_mark: 5 packages built:

- dpdk (linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- pktgen (linuxPackages.pktgen, linuxKernel.packages.linux_6_18.pktgen)
- odp-dpdk (linuxPackages.odp-dpdk)
- spdk
- vpp

---
### `aarch64-linux`
:x: 1 package failed to build:

- openvswitch-dpdk
:white_check_mark: 3 packages built:

- dpdk (linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- pktgen (linuxPackages.pktgen)
- vpp
