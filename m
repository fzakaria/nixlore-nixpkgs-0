From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.{tsme-test,acer-wmi-battery,msi-ec,mbp2018-bridge-drv}: restrict to x86
Date: Fri, 25 Sep 2026 19:28:35 +0000
Message-ID: <565822.c5838338474@nixpkgs.nixlore.dev>
In-Reply-To: <565822@nixpkgs.nixlore.dev>
References: <565822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565822#issuecomment-5838338474
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 565822`
Commit: [`d0361bd7c6c77ba392b15bbdc7d2550151b62b43`](https://github.com/NixOS/nixpkgs/commit/d0361bd7c6c77ba392b15bbdc7d2550151b62b43) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0361bd7c6c77ba392b15bbdc7d2550151b62b43..pull/565822/head))
Merge: [`443c1ce12e80738b0eb2eed63e9098976c57fe4b`](https://github.com/NixOS/nixpkgs/commit/443c1ce12e80738b0eb2eed63e9098976c57fe4b)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/36179474303/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`

  :fast_forward: 33 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.acer-wmi-battery
- linuxKernel.packages.linux_5_15.acer-wmi-battery
- linuxKernel.packages.linux_5_15.mbp2018-bridge-drv
- linuxKernel.packages.linux_5_15.tsme-test
- linuxKernel.packages.linux_6_1.acer-wmi-battery
- linuxKernel.packages.linux_6_1.mbp2018-bridge-drv
- linuxKernel.packages.linux_6_1.tsme-test
- linuxKernel.packages.linux_6_12.acer-wmi-battery
- linuxKernel.packages.linux_6_12.mbp2018-bridge-drv
- linuxKernel.packages.linux_6_12.msi-ec
- linuxKernel.packages.linux_6_12.tsme-test
- linuxKernel.packages.linux_6_18.acer-wmi-battery
- linuxKernel.packages.linux_6_18.mbp2018-bridge-drv
- linuxKernel.packages.linux_6_18.msi-ec
- linuxKernel.packages.linux_6_18.tsme-test
- linuxKernel.packages.linux_6_6.acer-wmi-battery
- linuxKernel.packages.linux_6_6.mbp2018-bridge-drv
- linuxKernel.packages.linux_6_6.msi-ec
- linuxKernel.packages.linux_6_6.tsme-test
- linuxKernel.packages.linux_7_2.acer-wmi-battery
- linuxKernel.packages.linux_7_2.mbp2018-bridge-drv
- linuxKernel.packages.linux_7_2.msi-ec
- linuxKernel.packages.linux_7_2.tsme-test
- linuxPackages.acer-wmi-battery
- linuxPackages.mbp2018-bridge-drv
- linuxPackages.msi-ec
- linuxPackages.tsme-test
- linuxPackages_latest.acer-wmi-battery
- linuxPackages_latest.mbp2018-bridge-drv
- linuxPackages_latest.msi-ec
- linuxPackages_latest.tsme-test
- linuxKernel.packages.linux_5_10.tsme-test
- linuxKernel.packages.linux_5_10.mbp2018-bridge-drv

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
