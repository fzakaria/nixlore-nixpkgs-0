From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: resolve symlinks in store path
Date: Sun, 18 Oct 2026 18:32:23 +0000
Message-ID: <575694.c6253573475@nixpkgs.nixlore.dev>
In-Reply-To: <575694@nixpkgs.nixlore.dev>
References: <575694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575694#issuecomment-6253573475
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575694`
Commit: `28097f5b95ba2cc7e9563bcf6d9faf957c997ed5`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- lixPackageSets.git.nixos-rebuild-ng

  :white_check_mark: 7 packages built:

- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- nixos-rebuild-ng
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
