From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.83 -> 0.0.84
Date: Thu, 24 Sep 2026 23:49:14 +0000
Message-ID: <566555.c5824196142@nixpkgs.nixlore.dev>
In-Reply-To: <566555@nixpkgs.nixlore.dev>
References: <566555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566555#issuecomment-5824196142
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 566555`
Commit: `ac18dbad6d91046fee0eea6965a262dc95ff5b0c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 8 packages built:

- python314Packages.ty
- ty
- python313Packages.ty
- nixos-test-driver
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

  ✅ 8 packages built:

- python314Packages.ty
- python313Packages.ty
- ty
- nixos-test-driver
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 4 packages built:

- python314Packages.ty
- ty
- python313Packages.ty
- nixos-test-driver
