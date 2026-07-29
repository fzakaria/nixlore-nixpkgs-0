From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: flake repl: resolve flake url with `nix flake metadata`
Date: Wed, 29 Jul 2026 14:40:03 +0000
Message-ID: <546840.c5119268032@nixpkgs.nixlore.dev>
In-Reply-To: <546840@nixpkgs.nixlore.dev>
References: <546840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546840#issuecomment-5119268032
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546840`
Commit: `83a89abeef7b94f0f6847e4c7ef6dd3933755cef`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.simple-container
- nixosTests.simple-vm

  :white_check_mark: 8 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- nixos-rebuild-ng
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
