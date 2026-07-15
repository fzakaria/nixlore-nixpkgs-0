From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ipu7: init
Date: Wed, 15 Jul 2026 06:05:06 +0000
Message-ID: <542085.c4977421745@nixpkgs.nixlore.dev>
In-Reply-To: <542085@nixpkgs.nixlore.dev>
References: <542085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542085#issuecomment-4977421745
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 542085`
Commit: [`57438b477883fe46a082be7fd141eab64edb5a73`](https://github.com/NixOS/nixpkgs/commit/57438b477883fe46a082be7fd141eab64edb5a73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57438b477883fe46a082be7fd141eab64edb5a73..pull/542085/head))
Merge: [`6260242fd2b9bb80a6fb3edcbcdc7bdc2cddba5a`](https://github.com/NixOS/nixpkgs/commit/6260242fd2b9bb80a6fb3edcbcdc7bdc2cddba5a)

Logs: https://github.com/aoli-al/nixpkgs-review-gha/actions/runs/29392727227/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 14 packages built:

- gst_all_1.icamerasrc-ipu6
- gst_all_1.icamerasrc-ipu6ep
- gst_all_1.icamerasrc-ipu6epmtl
- gst_all_1.icamerasrc-ipu75xa
- gst_all_1.icamerasrc-ipu7x
- ipu7-camera-bins
- ipu75xa-camera-hal
- ipu7x-camera-hal
- linuxKernel.packages.linux_6_12.ipu7-drivers
- linuxPackages.ipu7-drivers (linuxKernel.packages.linux_6_18.ipu7-drivers)
- linuxPackages_latest.ipu7-drivers (linuxKernel.packages.linux_7_1.ipu7-drivers)
- linuxPackages_xanmod.ipu7-drivers (linuxKernel.packages.linux_xanmod.ipu7-drivers)
- linuxPackages_xanmod_latest.ipu7-drivers (linuxKernel.packages.linux_xanmod_latest.ipu7-drivers, linuxPackages_xanmod_stable.ipu7-drivers)
- linuxPackages_zen.ipu7-drivers (linuxKernel.packages.linux_zen.ipu7-drivers)

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
