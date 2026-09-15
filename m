From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.80 -> 0.0.81
Date: Tue, 15 Sep 2026 08:25:09 +0000
Message-ID: <563432.c5677103731@nixpkgs.nixlore.dev>
In-Reply-To: <563432@nixpkgs.nixlore.dev>
References: <563432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563432#issuecomment-5677103731
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563432`
Commit: `c6c86bc48b60e5639e59018eaf217f6764f7d534`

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

  ✅ 8 packages built:

- python314Packages.ty
- python313Packages.ty
- ty
- nixos-test-driver
- tests.testers.nixosTest-example
- tests.trivial-builders.references
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 4 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
