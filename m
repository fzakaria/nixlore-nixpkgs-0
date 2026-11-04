From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.96 -> 0.0.97
Date: Wed, 04 Nov 2026 21:59:35 +0000
Message-ID: <583309.c6643190757@nixpkgs.nixlore.dev>
In-Reply-To: <583309@nixpkgs.nixlore.dev>
References: <583309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583309#issuecomment-6643190757
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583309`
Commit: `692a804fcddca8b0287f89eee8a215dc07c8cedb`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- vscode-extensions.astral-sh.ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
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

- vscode-extensions.astral-sh.ty
- python314Packages.ty
- nixos-test-driver
- python313Packages.ty
- ty
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python314Packages.ty
- python313Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
