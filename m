From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xone{,-dongle-firmware}: various fixes and updates
Date: Fri, 30 Jan 2026 23:06:07 +0000
Message-ID: <472163.c3826295756@nixpkgs.nixlore.dev>
In-Reply-To: <472163@nixpkgs.nixlore.dev>
References: <472163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472163#issuecomment-3826295756
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472163`
Commit: `f11eeceac9b456c7e888b2030cc96e01488860bd`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- linuxKernel.packages.linux_5_10.xone
- linuxKernel.packages.linux_5_15.xone
- linuxKernel.packages.linux_6_1.xone

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_6_12.xone
- linuxKernel.packages.linux_hardened.xone (linuxKernel.packages.linux_6_12_hardened.xone)
- linuxKernel.packages.linux_6_18.xone
- linuxKernel.packages.linux_6_6.xone
- linuxKernel.packages.linux_lqx.xone
- linuxKernel.packages.linux_xanmod.xone
- linuxKernel.packages.linux_xanmod_latest.xone (linuxKernel.packages.linux_xanmod_stable.xone)
- linuxKernel.packages.linux_zen.xone
- nixpkgs-manual
