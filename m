From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] nix-update: add missing yarn-berry-fetcher dependency
Date: Sun, 29 Nov 2026 02:17:59 +0000
Message-ID: <594841.c7249338941@nixpkgs.nixlore.dev>
In-Reply-To: <594841@nixpkgs.nixlore.dev>
References: <594841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594841#issuecomment-7249338941
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594841 --tests`
Commit: `ec4969c57808fec52ef485d8c22c115d4688bb9f`

---
### `x86_64-linux`

  ✅ 5 packages built:

- nix-update
- lixPackageSets.git.nix-update
- mdbook-graphviz
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.latest.nix-update)
- lixPackageSets.lix_2_96.nix-update

---
### `aarch64-linux`

  ✅ 5 packages built:

- nix-update
- lixPackageSets.stable.nix-update (lixPackageSets.latest.nix-update, lixPackageSets.lix_2_95.nix-update)
- lixPackageSets.git.nix-update
- lixPackageSets.lix_2_96.nix-update
- mdbook-graphviz

---
### `aarch64-darwin`

  ✅ 5 packages built:

- lixPackageSets.latest.nix-update (lixPackageSets.stable.nix-update, lixPackageSets.lix_2_95.nix-update)
- nix-update
- mdbook-graphviz
- lixPackageSets.git.nix-update
- lixPackageSets.lix_2_96.nix-update
