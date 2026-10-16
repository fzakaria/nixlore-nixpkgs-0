From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.87 -> 0.0.88
Date: Fri, 16 Oct 2026 09:28:36 +0000
Message-ID: <574482.c6212456910@nixpkgs.nixlore.dev>
In-Reply-To: <574482@nixpkgs.nixlore.dev>
References: <574482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574482#issuecomment-6212456910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574482`
Commit: `618b426a0ae0a942e14297914e758595a7b3a2de`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python314Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- python313Packages.ty
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- python314Packages.ty
- ty
- nixos-test-driver
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python314Packages.ty
- ty
- nixos-test-driver
- python313Packages.ty
- vscode-extensions.astral-sh.ty
