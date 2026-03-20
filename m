From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katana-usb-audio: init at unstable-2026-03-20; nixos/katana-usb-audio: init
Date: Fri, 20 Mar 2026 21:55:12 +0000
Message-ID: <501771.c4101152299@nixpkgs.nixlore.dev>
In-Reply-To: <501771@nixpkgs.nixlore.dev>
References: <501771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501771#issuecomment-4101152299
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501771`
Commit: `0eb337c48c090de358bf712bd6129a8be7bba03f`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_15.katana-usb-audio
- linuxKernel.packages.linux_6_1.katana-usb-audio
- linuxKernel.packages.linux_6_12.katana-usb-audio
- linuxKernel.packages.linux_hardened.katana-usb-audio (linuxKernel.packages.linux_6_12_hardened.katana-usb-audio)
- linuxPackages.katana-usb-audio (linuxKernel.packages.linux_6_18.katana-usb-audio)
- linuxPackages_latest.katana-usb-audio (linuxKernel.packages.linux_6_19.katana-usb-audio)
- linuxKernel.packages.linux_6_6.katana-usb-audio
- linuxPackages_xanmod.katana-usb-audio (linuxKernel.packages.linux_xanmod.katana-usb-audio)
- linuxPackages_xanmod_latest.katana-usb-audio (linuxKernel.packages.linux_xanmod_latest.katana-usb-audio, linuxPackages_xanmod_stable.katana-usb-audio)
- linuxPackages_zen.katana-usb-audio (linuxKernel.packages.linux_zen.katana-usb-audio)
