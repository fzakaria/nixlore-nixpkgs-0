From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: fix Vulkan loader lookup in VBoxDxVk
Date: Fri, 13 Nov 2026 22:07:40 +0000
Message-ID: <579100.c6866108745@nixpkgs.nixlore.dev>
In-Reply-To: <579100@nixpkgs.nixlore.dev>
References: <579100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579100#issuecomment-6866108745
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ea7da58`](https://github.com/Defelo/nixpkgs-review-gha/commit/ea7da589b8ff87ff2492ce3a5bc1f7f1391e47ae))

Command: `nixpkgs-review pr 579100`
Commit: [`57c7e1e074c399443d2c256a82f0c4cae5d3f959`](https://github.com/NixOS/nixpkgs/commit/57c7e1e074c399443d2c256a82f0c4cae5d3f959) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57c7e1e074c399443d2c256a82f0c4cae5d3f959..pull/579100/head))
Merge: [`bd7013da2edfb3f71048af3629ec717adeafb70b`](https://github.com/NixOS/nixpkgs/commit/bd7013da2edfb3f71048af3629ec717adeafb70b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/43478692417/attempts/1

---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_7_2.virtualbox

  :white_check_mark: 13 packages built:

- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxKernel.packages.linux_6_12.virtualbox
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_3.virtualbox)
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- virtualbox
- virtualboxHardened
- virtualboxHeadless
- virtualboxWithExtpack
- virtualboxKvm

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
