From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.97 -> 0.0.98
Date: Thu, 05 Nov 2026 19:00:05 +0000
Message-ID: <583704.c6666606960@nixpkgs.nixlore.dev>
In-Reply-To: <583704@nixpkgs.nixlore.dev>
References: <583704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583704#issuecomment-6666606960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583704`
Commit: `4a51f235272bffe937e99a363fb9bf5036ef9e3f`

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
- nixos-test-driver
- vscode-extensions.astral-sh.ty
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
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
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python313Packages.ty
- ty
- nixos-test-driver
- python314Packages.ty
- vscode-extensions.astral-sh.ty
