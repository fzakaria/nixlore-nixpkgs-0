From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dpdk: 26.03 -> 26.07
Date: Fri, 16 Oct 2026 16:51:16 +0000
Message-ID: <574412.c6220393271@nixpkgs.nixlore.dev>
In-Reply-To: <574412@nixpkgs.nixlore.dev>
References: <574412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574412#issuecomment-6220393271
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574412`
Commit: [`b2742ec6b31e7f96009d3338e56dee19a505208c`](https://github.com/NixOS/nixpkgs/commit/b2742ec6b31e7f96009d3338e56dee19a505208c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b2742ec6b31e7f96009d3338e56dee19a505208c..pull/574412/head))
Merge: [`7d2ae82e25431eb7f1a78bf96fc96a73d083e2ee`](https://github.com/NixOS/nixpkgs/commit/7d2ae82e25431eb7f1a78bf96fc96a73d083e2ee)

Triggered by @stepbrobd (81826728)
Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/38925142592/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- openvswitch-dpdk
- vpp
:white_check_mark: 4 packages built:

- dpdk (linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages.dpdk, linuxPackages_latest.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- odp-dpdk (linuxPackages.odp-dpdk)
- pktgen (linuxPackages.pktgen)
- spdk

---
### `aarch64-linux`
:x: 1 package failed to build:

- vpp
:white_check_mark: 3 packages built:

- dpdk (linuxKernel.packages.linux_6_1.dpdk, linuxKernel.packages.linux_6_12.dpdk, linuxKernel.packages.linux_6_18.dpdk, linuxKernel.packages.linux_6_6.dpdk, linuxKernel.packages.linux_7_2.dpdk, linuxKernel.packages.linux_xanmod.dpdk, linuxKernel.packages.linux_xanmod_latest.dpdk, linuxKernel.packages.linux_xanmod_stable.dpdk, linuxKernel.packages.linux_zen.dpdk, linuxPackages_latest.dpdk, linuxPackages.dpdk, linuxPackages_xanmod.dpdk, linuxPackages_xanmod_latest.dpdk, linuxPackages_xanmod_stable.dpdk, linuxPackages_zen.dpdk)
- pktgen (linuxPackages.pktgen)
- openvswitch-dpdk
