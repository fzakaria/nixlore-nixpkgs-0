From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Wed, 11 Feb 2026 07:38:50 +0000
Message-ID: <485821.c3882831468@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#issuecomment-3882831468
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485821 --package pkgsCross.gnu64.selinuxPackages.selinux-python --package selinuxPackages.libsepol --package pkgsCross.riscv64.selinuxPackages.selinux-python`
Commit: `8b7455409b0da0eb31ef76e80d7d40f74fcf518a`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- pkgsCross.gnu64.selinuxPackages.selinux-python
- pkgsCross.riscv64.selinuxPackages.selinux-python
- selinuxPackages.libsepol
- selinuxPackages.libsepol.bin (selinuxPackages.libsepol.bin.bin, selinuxPackages.libsepol.bin.dev, selinuxPackages.libsepol.bin.man)
- selinuxPackages.libsepol.dev (selinuxPackages.libsepol.dev.bin, selinuxPackages.libsepol.dev.dev, selinuxPackages.libsepol.dev.man)
- selinuxPackages.libsepol.man (selinuxPackages.libsepol.man.bin, selinuxPackages.libsepol.man.dev, selinuxPackages.libsepol.man.man)
