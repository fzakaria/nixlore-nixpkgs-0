From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: rename from nixos-rebuild-ng
Date: Thu, 10 Dec 2026 19:10:38 +0000
Message-ID: <599922.c7597379314@nixpkgs.nixlore.dev>
In-Reply-To: <599922@nixpkgs.nixlore.dev>
References: <599922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599922#issuecomment-7597379314
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599922`
Commit: `57b521348575e93d9ecb2b11e8e2460735bd5692`

---
### `x86_64-linux`

  ⏩ 6 packages present in ofBorg's evaluation, but not found in the checkout:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.latest.nixos-rebuild-ng
- lixPackageSets.lix_2_95.nixos-rebuild-ng
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- lixPackageSets.stable.nixos-rebuild-ng
- nixos-rebuild-ng

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ✅ 8 packages built:

- lixPackageSets.git.nixos-rebuild
- lixPackageSets.lix_2_96.nixos-rebuild
- lixPackageSets.stable.nixos-rebuild (lixPackageSets.latest.nixos-rebuild, lixPackageSets.lix_2_95.nixos-rebuild)
- nixos-rebuild
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references
