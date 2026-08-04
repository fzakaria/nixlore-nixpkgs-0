From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 610.43.03 -> 610.57.04
Date: Tue, 04 Aug 2026 17:23:12 +0000
Message-ID: <549205.c5182404597@nixpkgs.nixlore.dev>
In-Reply-To: <549205@nixpkgs.nixlore.dev>
References: <549205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549205#issuecomment-5182404597
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549205 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `14e8b3d4485113ff1310e45969c010e27a8b7708`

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
