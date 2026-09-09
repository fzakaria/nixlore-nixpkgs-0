From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.new_feature: 610.57.04 -> 615.71.09
Date: Wed, 09 Sep 2026 16:57:19 +0000
Message-ID: <561660.c5605608901@nixpkgs.nixlore.dev>
In-Reply-To: <561660@nixpkgs.nixlore.dev>
References: <561660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561660#issuecomment-5605608901
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561660 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `94008c82687e225c845a2c4a63fb75bc1fdb58da`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_6_1.nvidia_x11_latest (linuxKernel.packages.linux_5_10.nvidia_x11_latest, linuxKernel.packages.linux_6_12.nvidia_x11_latest, linuxKernel.packages.linux_6_18.nvidia_x11_latest, linuxKernel.packages.linux_6_6.nvidia_x11_latest, linuxKernel.packages.linux_7_2.nvidia_x11_latest, linuxKernel.packages.linux_xanmod.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest, linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest, linuxKernel.packages.linux_zen.nvidia_x11_latest)
- linuxKernel.packages.linux_5_10.nvidia_x11_latest_open
- linuxKernel.packages.linux_5_15.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_18.nvidia_x11_latest_open
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open
- linuxKernel.packages.linux_7_2.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_latest_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_latest_open)
- linuxKernel.packages.linux_zen.nvidia_x11_latest_open
