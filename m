From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchar: init at 3.0.1; nixos/watcharr: init module; nixosTests.watcharr: init
Date: Mon, 01 Jun 2026 17:20:50 +0000
Message-ID: <526755.c4594890819@nixpkgs.nixlore.dev>
In-Reply-To: <526755@nixpkgs.nixlore.dev>
References: <526755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526755#issuecomment-4594890819
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526755 --additional-package watcharr.tests`
Commit: [`fb4b633661ee4f44cc29380352055f194ad27b32`](https://github.com/NixOS/nixpkgs/commit/fb4b633661ee4f44cc29380352055f194ad27b32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb4b633661ee4f44cc29380352055f194ad27b32..pull/526755/head))
Merge: [`50c4a242cf5a4492d2fe12be261de749d1bdc8bb`](https://github.com/NixOS/nixpkgs/commit/50c4a242cf5a4492d2fe12be261de749d1bdc8bb)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26770157877

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- watcharr
- watcharr.tests.watcharr

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- watcharr.tests.watcharr

  :white_check_mark: 1 package built:

- watcharr

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
