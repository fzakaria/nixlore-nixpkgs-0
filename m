From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.81 -> 0.0.82
Date: Sat, 19 Sep 2026 10:08:18 +0000
Message-ID: <564843.c5740944947@nixpkgs.nixlore.dev>
In-Reply-To: <564843@nixpkgs.nixlore.dev>
References: <564843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564843#issuecomment-5740944947
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564843`
Commit: `203e81069a23f023faf0944b04df474e5f09f651`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 8 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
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

  ✅ 8 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 4 packages built:

- ty
- python314Packages.ty
- python313Packages.ty
- nixos-test-driver
