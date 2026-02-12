From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Thu, 12 Feb 2026 04:30:59 +0000
Message-ID: <485821.c3888628761@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#issuecomment-3888628761
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485821 --package pkgsCross.riscv64.selinuxPackages.selinux-python --package pkgsCross.gnu64.selinuxPackages.selinux-python --package selinuxPackages.libsepol`
Commit: `f9a2e0161171a0f20e99bf241350217073551c47`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- pkgsCross.gnu64.selinuxPackages.selinux-python
- pkgsCross.riscv64.selinuxPackages.selinux-python
- selinuxPackages.libsepol
- selinuxPackages.libsepol.bin (selinuxPackages.libsepol.bin.bin, selinuxPackages.libsepol.bin.dev, selinuxPackages.libsepol.bin.man)
- selinuxPackages.libsepol.dev (selinuxPackages.libsepol.dev.bin, selinuxPackages.libsepol.dev.dev, selinuxPackages.libsepol.dev.man)
- selinuxPackages.libsepol.man (selinuxPackages.libsepol.man.bin, selinuxPackages.libsepol.man.dev, selinuxPackages.libsepol.man.man)
