From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.95 -> 0.0.96
Date: Wed, 04 Nov 2026 11:37:31 +0000
Message-ID: <582783.c6629594384@nixpkgs.nixlore.dev>
In-Reply-To: <582783@nixpkgs.nixlore.dev>
References: <582783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582783#issuecomment-6629594384
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582783`
Commit: `12214b623af969ff3ac1233be846e205282dd346`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python314Packages.ty
- python313Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- ty
- vscode-extensions.astral-sh.ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python313Packages.ty
- vscode-extensions.astral-sh.ty
- python314Packages.ty
- ty
- nixos-test-driver
