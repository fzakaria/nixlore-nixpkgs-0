From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.57 -> 0.0.58
Date: Fri, 10 Jul 2026 14:05:19 +0000
Message-ID: <540229.c4936152240@nixpkgs.nixlore.dev>
In-Reply-To: <540229@nixpkgs.nixlore.dev>
References: <540229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540229#issuecomment-4936152240
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540229`
Commit: `9159ce738ce1e8f8702748a3059c5685860b8599`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nixosTests.simple-container

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 8 packages built:

- nixos-test-driver
- python313Packages.ty
- python314Packages.ty
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- ty

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nixosTests.simple-container

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 8 packages built:

- nixos-test-driver
- python313Packages.ty
- python314Packages.ty
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- ty

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- nixos-test-driver
- python313Packages.ty
- python314Packages.ty
- ty
