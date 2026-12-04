From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: mypy -> ty
Date: Fri, 04 Dec 2026 18:48:38 +0000
Message-ID: <597490.c7420950152@nixpkgs.nixlore.dev>
In-Reply-To: <597490@nixpkgs.nixlore.dev>
References: <597490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597490#issuecomment-7420950152
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 597490`
Commit: `6af2c9af66d165234737ebef4dd2ed6b45938932`

---
### `aarch64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 5 packages failed to build:

- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  ✅ 3 packages built:

- lixPackageSets.lix_2_96.nixos-rebuild-ng
- lixPackageSets.git.nixos-rebuild-ng
- nixos-rebuild-ng

---
### `aarch64-darwin`

  ✅ 4 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.latest.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.stable.nixos-rebuild-ng)
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- nixos-rebuild-ng
