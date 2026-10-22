From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.90 -> 0.0.91
Date: Thu, 22 Oct 2026 21:06:15 +0000
Message-ID: <577524.c6351309698@nixpkgs.nixlore.dev>
In-Reply-To: <577524@nixpkgs.nixlore.dev>
References: <577524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577524#issuecomment-6351309698
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577524`
Commit: `1795b109969fbe73b605a0ddd5b3fd5ce837723b`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- nixosTests.simple-container

  ✅ 1 test built:

- nixosTests.simple-vm

  ✅ 9 packages built:

- ty
- vscode-extensions.astral-sh.ty
- python314Packages.ty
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

- ty
- python314Packages.ty
- python313Packages.ty
- vscode-extensions.astral-sh.ty
- nixos-test-driver
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network

---
### `aarch64-darwin`

  ✅ 5 packages built:

- python313Packages.ty
- vscode-extensions.astral-sh.ty
- ty
- python314Packages.ty
- nixos-test-driver
