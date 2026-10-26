From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.91 -> 0.0.92
Date: Mon, 26 Oct 2026 23:27:31 +0000
Message-ID: <579406.c6429765448@nixpkgs.nixlore.dev>
In-Reply-To: <579406@nixpkgs.nixlore.dev>
References: <579406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579406#issuecomment-6429765448
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579406`
Commit: `1b8fe7b7f28d90f48072bd0a80e62e11232bd82c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python314Packages.ty
- nixos-test-driver
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- ty
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python314Packages.ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- ty
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python314Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- python313Packages.ty
