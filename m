From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: fix build for -none-elf targets
Date: Fri, 11 Sep 2026 03:42:06 +0000
Message-ID: <556454.c5629107787@nixpkgs.nixlore.dev>
In-Reply-To: <556454@nixpkgs.nixlore.dev>
References: <556454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556454#issuecomment-5629107787
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556454 --additional-package OVMF.tests`
Commit: `ff13100ada938dcaf76abe4c00da4bb607c04112`

---
### `aarch64-linux`

  ✅ 2 tests built:

- OVMF.tests.secureBoot-systemd-boot
- OVMF.tests.basic-systemd-boot

  ✅ 4 packages built:

- OVMF
- OVMFFull
- goldboot
- quickemu
