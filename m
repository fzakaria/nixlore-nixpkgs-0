From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.v4l2loopback: fix modules.devname conflict
Date: Tue, 20 Oct 2026 12:06:05 +0000
Message-ID: <575861.c6290448857@nixpkgs.nixlore.dev>
In-Reply-To: <575861@nixpkgs.nixlore.dev>
References: <575861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575861#issuecomment-6290448857
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575861`
Commit: [`fde6cf0bc17a2315355490ca6894cd8cbf6690d9`](https://github.com/NixOS/nixpkgs/commit/fde6cf0bc17a2315355490ca6894cd8cbf6690d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fde6cf0bc17a2315355490ca6894cd8cbf6690d9..pull/575861/head))
Merge: [`3c3ec6183fd768065bbb3cb7fccedc747624bc9e`](https://github.com/NixOS/nixpkgs/commit/3c3ec6183fd768065bbb3cb7fccedc747624bc9e)

Logs: https://github.com/sheeeng/defelo-nixpkgs-review-gha/actions/runs/39419044677/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_1.v4l2loopback
- linuxKernel.packages.linux_6_6.v4l2loopback
- linuxPackages.v4l2loopback (linuxKernel.packages.linux_6_18.v4l2loopback)
- linuxKernel.packages.linux_7_2.v4l2loopback
- linuxKernel.packages.linux_6_12.v4l2loopback
- linuxPackages_xanmod.v4l2loopback (linuxKernel.packages.linux_xanmod.v4l2loopback)
- linuxPackages_xanmod_latest.v4l2loopback (linuxKernel.packages.linux_xanmod_latest.v4l2loopback, linuxPackages_xanmod_stable.v4l2loopback)
- linuxPackages_zen.v4l2loopback (linuxKernel.packages.linux_zen.v4l2loopback)
- linuxPackages_latest.v4l2loopback

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- linuxKernel.packages.linux_6_12.v4l2loopback
- linuxKernel.packages.linux_6_1.v4l2loopback
- linuxPackages.v4l2loopback (linuxKernel.packages.linux_6_18.v4l2loopback)
- linuxPackages_latest.v4l2loopback
- linuxKernel.packages.linux_7_2.v4l2loopback
- linuxKernel.packages.linux_6_6.v4l2loopback

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
