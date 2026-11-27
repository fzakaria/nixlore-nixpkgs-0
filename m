From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: use a per-run temp root in test_tmpdir
Date: Fri, 27 Nov 2026 16:28:40 +0000
Message-ID: <588801.c7223306668@nixpkgs.nixlore.dev>
In-Reply-To: <588801@nixpkgs.nixlore.dev>
References: <588801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588801#issuecomment-7223306668
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588801`
Commit: `c655af31841e268a3edb2ed7f77f443963844d80`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 8 packages built:

- lixPackageSets.git.nixos-rebuild-ng
- lixPackageSets.stable.nixos-rebuild-ng (lixPackageSets.lix_2_95.nixos-rebuild-ng, lixPackageSets.latest.nixos-rebuild-ng)
- nixos-rebuild-ng
- lixPackageSets.lix_2_96.nixos-rebuild-ng
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network
- tests.trivial-builders.references
