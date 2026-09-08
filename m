From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.78 -> 0.0.79
Date: Tue, 08 Sep 2026 06:15:39 +0000
Message-ID: <561144.c5580206397@nixpkgs.nixlore.dev>
In-Reply-To: <561144@nixpkgs.nixlore.dev>
References: <561144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561144#issuecomment-5580206397
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561144`
Commit: `efdfd135a93702e94688fe1b75afe6abe7b8c19f`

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
