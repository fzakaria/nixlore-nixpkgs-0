From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: replace assert_has_calls with plain pytest asserts
Date: Sun, 04 Oct 2026 09:16:48 +0000
Message-ID: <569973.c5978440840@nixpkgs.nixlore.dev>
In-Reply-To: <569973@nixpkgs.nixlore.dev>
References: <569973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569973#issuecomment-5978440840
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569973`
Commit: `f393260b36bcf3c3637454e2d060375099b6ec9d`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 8 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.latest.nixos-rebuild-ng)
- nixos-rebuild-ng
- lixPackageSets.lix_2_94.nixos-rebuild-ng
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
