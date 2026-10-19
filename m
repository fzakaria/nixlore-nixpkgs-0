From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] incus-lts: 7.0.1 -> 7.0.2
Date: Mon, 19 Oct 2026 16:25:02 +0000
Message-ID: <576006.c6271950335@nixpkgs.nixlore.dev>
In-Reply-To: <576006@nixpkgs.nixlore.dev>
References: <576006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576006#issuecomment-6271950335
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 576006 --additional-package nixosTests.incus-lts --additional-package nixosTests.incus`
Commit: `96bf2b848d4c41b68620e8eee60af915228bc0bc`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 16 tests built:

- nixosTests.incus-lts.lvm
- nixosTests.incus-lts.openvswitch
- nixosTests.incus-lts.ui
- nixosTests.incus-lts.zfs
- nixosTests.incus-lts.container
- nixosTests.incus-lts.virtual-machine
- nixosTests.incus-lts.all
- nixosTests.incus-lts.channel
- nixosTests.incus.all
- nixosTests.incus.container
- nixosTests.incus.channel
- nixosTests.incus.openvswitch
- nixosTests.incus.lvm
- nixosTests.incus.ui
- nixosTests.incus.virtual-machine
- nixosTests.incus.zfs

  ✅ 1 package built:

- incus-lts
