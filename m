From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Mon, 13 Jul 2026 19:31:25 +0000
Message-ID: <533428.c4961817423@nixpkgs.nixlore.dev>
In-Reply-To: <533428@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#issuecomment-4961817423
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533428 --additional-package nixosTests.incus-lts --additional-package nixosTests.incus`
Commit: `bd022e3c5a54b5f05eeb92cd02a82d2fc76a65f2`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 16 tests built:

- nixosTests.incus-lts.all
- nixosTests.incus-lts.channel
- nixosTests.incus-lts.container
- nixosTests.incus-lts.lvm
- nixosTests.incus-lts.openvswitch
- nixosTests.incus-lts.ui
- nixosTests.incus-lts.virtual-machine
- nixosTests.incus-lts.zfs
- nixosTests.incus.all
- nixosTests.incus.channel
- nixosTests.incus.container
- nixosTests.incus.lvm
- nixosTests.incus.openvswitch
- nixosTests.incus.ui
- nixosTests.incus.virtual-machine
- nixosTests.incus.zfs
