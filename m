From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_19.virtualbox: fix build
Date: Sun, 08 Mar 2026 19:46:58 +0000
Message-ID: <497995.c4019859298@nixpkgs.nixlore.dev>
In-Reply-To: <497995@nixpkgs.nixlore.dev>
References: <497995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497995#issuecomment-4019859298
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497995`
Commit: [`072b3af762b1dd2292d38fc245e06c1c01780c90`](https://github.com/NixOS/nixpkgs/commit/072b3af762b1dd2292d38fc245e06c1c01780c90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/072b3af762b1dd2292d38fc245e06c1c01780c90..pull/497995/head))
Merge: [`602605cdee7e6679855a4b2c556827d6024e6f97`](https://github.com/NixOS/nixpkgs/commit/602605cdee7e6679855a4b2c556827d6024e6f97)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/22828376419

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
