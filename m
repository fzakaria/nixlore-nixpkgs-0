From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] singularity: 4.4.1 -> 4.4.2
Date: Mon, 02 Nov 2026 10:00:58 +0000
Message-ID: <528612.c6574296236@nixpkgs.nixlore.dev>
In-Reply-To: <528612@nixpkgs.nixlore.dev>
References: <528612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528612#issuecomment-6574296236
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528612 --tests`
Commit: `3939b1c0c0bcbee26e566d34f876a8098bc4b2d4`

---
### `x86_64-linux`

  ✅ 3 tests built:

- udocker.tests.version
- singularity.tests.image-hello-cowsay
- singularity-overriden-nixos.tests.image-hello-cowsay

  ✅ 3 packages built:

- singularity-overriden-nixos
- singularity
- udocker

---
### `aarch64-linux`

  ✅ 3 tests built:

- udocker.tests.version
- singularity.tests.image-hello-cowsay
- singularity-overriden-nixos.tests.image-hello-cowsay

  ✅ 3 packages built:

- singularity
- singularity-overriden-nixos
- udocker
