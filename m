From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: 25.09.3 -> 25.09.4
Date: Sat, 09 May 2026 17:01:08 +0000
Message-ID: <518430.c4413061574@nixpkgs.nixlore.dev>
In-Reply-To: <518430@nixpkgs.nixlore.dev>
References: <518430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518430#issuecomment-4413061574
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518430`
Commit: [`f7c91d08f14a9aa2ff610a8b67d9a6638c4b2785`](https://github.com/NixOS/nixpkgs/commit/f7c91d08f14a9aa2ff610a8b67d9a6638c4b2785) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7c91d08f14a9aa2ff610a8b67d9a6638c4b2785..pull/518430/head))
Merge: [`18bbaaa97ef32531ed9c8d2831f2f1ca8c8e48db`](https://github.com/NixOS/nixpkgs/commit/18bbaaa97ef32531ed9c8d2831f2f1ca8c8e48db)

Logs: https://github.com/euank/nixpkgs-review-gha/actions/runs/25605606401

---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- anki
- anki-sync-server
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- anki
- anki-sync-server
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- anki
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

  :white_check_mark: 6 packages built:

- anki-sync-server
- python313Packages.anki-mac-helper
- python313Packages.anki-mac-helper.dist
- python314Packages.anki-mac-helper
- python314Packages.anki-mac-helper.dist
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- anki
- anki.doc
- anki.lib
- anki.man
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist

  :white_check_mark: 6 packages built:

- anki-sync-server
- python313Packages.anki-mac-helper
- python313Packages.anki-mac-helper.dist
- python314Packages.anki-mac-helper
- python314Packages.anki-mac-helper.dist
- tests.config-nix-unit
