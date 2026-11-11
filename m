From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.aws-neuronx: init at 2.31.7.0
Date: Wed, 11 Nov 2026 20:15:25 +0000
Message-ID: <586154.c6806254535@nixpkgs.nixlore.dev>
In-Reply-To: <586154@nixpkgs.nixlore.dev>
References: <586154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586154#issuecomment-6806254535
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586154`
Commit: `3d2fc3a03de85c05ed94ba33bb90b19aabe42b5f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxPackages_zen.aws-neuronx (linuxKernel.packages.linux_zen.aws-neuronx)

  ✅ 7 packages built:

- linuxPackages.aws-neuronx (linuxKernel.packages.linux_6_18.aws-neuronx)
- linuxKernel.packages.linux_6_1.aws-neuronx
- linuxPackages_xanmod.aws-neuronx (linuxKernel.packages.linux_xanmod.aws-neuronx)
- linuxKernel.packages.linux_6_12.aws-neuronx
- linuxKernel.packages.linux_6_6.aws-neuronx
- linuxPackages_latest.aws-neuronx (linuxKernel.packages.linux_7_3.aws-neuronx)
- linuxPackages_xanmod_stable.aws-neuronx (linuxKernel.packages.linux_xanmod_latest.aws-neuronx, linuxPackages_xanmod_latest.aws-neuronx, linuxKernel.packages.linux_xanmod_stable.aws-neuronx)

---
### `aarch64-linux`

  ✅ 5 packages built:

- linuxKernel.packages.linux_6_1.aws-neuronx
- linuxKernel.packages.linux_6_12.aws-neuronx
- linuxPackages_latest.aws-neuronx (linuxKernel.packages.linux_7_3.aws-neuronx)
- linuxPackages.aws-neuronx (linuxKernel.packages.linux_6_18.aws-neuronx)
- linuxKernel.packages.linux_6_6.aws-neuronx
