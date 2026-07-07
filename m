From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 610.43.02 -> 610.43.03
Date: Tue, 07 Jul 2026 21:10:40 +0000
Message-ID: <539385.c4908980665@nixpkgs.nixlore.dev>
In-Reply-To: <539385@nixpkgs.nixlore.dev>
References: <539385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539385#issuecomment-4908980665
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539385 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `0bb7750e6a12f4f945714cd9316b1f8cb9d48a53`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_6_1.nvidia_x11_latest (linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_6_12.nvidia_x11_latest, linuxKernel.packages.linux_6_18.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_7_1.nvidia_x11_latest, linuxKernel.packages.linux_xanmod.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest, linuxKernel.packages.linux_zen.nvidia_x11_latest)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_18.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_7_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest_open)
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
