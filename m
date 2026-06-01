From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus: fix lxc environment quoting
Date: Mon, 01 Jun 2026 14:49:06 +0000
Message-ID: <526732.c4593713616@nixpkgs.nixlore.dev>
In-Reply-To: <526732@nixpkgs.nixlore.dev>
References: <526732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526732#issuecomment-4593713616
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526732 --additional-package nixosTests.incus`
Commit: `ded934aa3a5b55f643b45b1d1f5bacd10ac7a4c4`

---
### `x86_64-linux`

  :white_check_mark: 8 tests built:

- nixosTests.incus.all
- nixosTests.incus.channel
- nixosTests.incus.container
- nixosTests.incus.lvm
- nixosTests.incus.openvswitch
- nixosTests.incus.ui
- nixosTests.incus.virtual-machine
- nixosTests.incus.zfs

  :white_check_mark: 3 packages built:

- incus
- incus.agent_loader
- incus.doc

---
### `aarch64-linux`

  :white_check_mark: 8 tests built:

- nixosTests.incus.all
- nixosTests.incus.channel
- nixosTests.incus.container
- nixosTests.incus.lvm
- nixosTests.incus.openvswitch
- nixosTests.incus.ui
- nixosTests.incus.virtual-machine
- nixosTests.incus.zfs

  :white_check_mark: 3 packages built:

- incus
- incus.agent_loader
- incus.doc
