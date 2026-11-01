From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Sun, 01 Nov 2026 22:47:29 +0000
Message-ID: <528612.c6565039320@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#issuecomment-6565039320
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528612 --tests`
Commit: `f7a31aab7303b8062aa286b065a9443c183ac0fb`

---
### `x86_64-linux`

  ✅ 3 tests built:

- udocker.tests.version
- singularity.tests.image-hello-cowsay
- singularity-overriden-nixos.tests.image-hello-cowsay

  ✅ 3 packages built:

- singularity
- singularity-overriden-nixos
- udocker

---
### `aarch64-linux`

  ✅ 3 tests built:

- singularity.tests.image-hello-cowsay
- udocker.tests.version
- singularity-overriden-nixos.tests.image-hello-cowsay

  ✅ 3 packages built:

- singularity
- singularity-overriden-nixos
- udocker
