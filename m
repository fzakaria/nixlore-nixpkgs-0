From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.11] mdadm: resolve modprobe through its store path
Date: Wed, 02 Dec 2026 19:06:50 +0000
Message-ID: <596744.c7355641848@nixpkgs.nixlore.dev>
In-Reply-To: <596744@nixpkgs.nixlore.dev>
References: <596744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596744#issuecomment-7355641848
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596744 --package mdadm.tests`
Commit: `421d3c548d6af62010a121591a1546a4208c14b7`

---
### `x86_64-linux`

  ✅ 3 tests built:

- mdadm.tests.swraid-stage2
- mdadm.tests.systemd-initrd-swraid
- mdadm.tests.installer-swraid
