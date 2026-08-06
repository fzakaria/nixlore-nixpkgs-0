From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.67 -> 0.0.69
Date: Thu, 06 Aug 2026 21:17:48 +0000
Message-ID: <549776.c5209186672@nixpkgs.nixlore.dev>
In-Reply-To: <549776@nixpkgs.nixlore.dev>
References: <549776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549776#issuecomment-5209186672
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549776`
Commit: `316eb02f25da546d28a21eb395b254382e57c3da`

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
