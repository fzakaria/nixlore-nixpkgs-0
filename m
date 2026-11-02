From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.4.2 -> 4.6.0
Date: Mon, 02 Nov 2026 10:50:22 +0000
Message-ID: <582186.c6575279489@nixpkgs.nixlore.dev>
In-Reply-To: <582186@nixpkgs.nixlore.dev>
References: <582186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582186#issuecomment-6575279489
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582186 --tests`
Commit: `b51386a83d7143e373e0c6a15e9ad3c6b255d61f`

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
