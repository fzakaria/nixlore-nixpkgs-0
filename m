From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.88 -> 0.0.89
Date: Fri, 16 Oct 2026 21:31:55 +0000
Message-ID: <574839.c6225097212@nixpkgs.nixlore.dev>
In-Reply-To: <574839@nixpkgs.nixlore.dev>
References: <574839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574839#issuecomment-6225097212
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574839`
Commit: `04447e98784f2ae55db7c4cacaceaaf1b0f9d7be`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- vscode-extensions.astral-sh.ty
- python314Packages.ty
- ty
- python313Packages.ty
- nixos-test-driver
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

- python314Packages.ty
- vscode-extensions.astral-sh.ty
- python313Packages.ty
- ty
- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python314Packages.ty
- ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
