From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: create custom profile directory on set_profile()
Date: Sat, 29 Aug 2026 15:51:30 +0000
Message-ID: <557723.c5463364687@nixpkgs.nixlore.dev>
In-Reply-To: <557723@nixpkgs.nixlore.dev>
References: <557723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557723#issuecomment-5463364687
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557723`
Commit: `2420dbadd28a10346c35f5894c8a757a6abe7e84`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.simple-container

  :white_check_mark: 1 test built:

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
