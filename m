From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.92 -> 0.0.93
Date: Wed, 28 Oct 2026 10:06:03 +0000
Message-ID: <579955.c6466138744@nixpkgs.nixlore.dev>
In-Reply-To: <579955@nixpkgs.nixlore.dev>
References: <579955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579955#issuecomment-6466138744
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579955`
Commit: `d73ae6d004fb234e0109efdcd63602d206f99148`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
- vscode-extensions.astral-sh.ty
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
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
- nixos-test-driver
- python313Packages.ty
- ty
- vscode-extensions.astral-sh.ty
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- ty
- python314Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- python313Packages.ty
