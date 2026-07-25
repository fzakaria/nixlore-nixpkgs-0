From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: 0.0.61 -> 0.0.63
Date: Sat, 25 Jul 2026 15:21:30 +0000
Message-ID: <544469.c5079033548@nixpkgs.nixlore.dev>
In-Reply-To: <544469@nixpkgs.nixlore.dev>
References: <544469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544469#issuecomment-5079033548
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 544469`
Commit: `9fcb0693b8a6069464cf0bf91b508cd70be6645e`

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
