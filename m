From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anki: 26.09.3 -> 26.09.4
Date: Wed, 18 Nov 2026 14:47:58 +0000
Message-ID: <589931.c6981989371@nixpkgs.nixlore.dev>
In-Reply-To: <589931@nixpkgs.nixlore.dev>
References: <589931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589931#issuecomment-6981989371
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 589931`
Commit: [`ce90aed9be208a7c7c366564c44e6f9e5b03960d`](https://github.com/NixOS/nixpkgs/commit/ce90aed9be208a7c7c366564c44e6f9e5b03960d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce90aed9be208a7c7c366564c44e6f9e5b03960d..pull/589931/head))
Merge: [`4e582e9f09d2c8da195d86e3faf49def6659457e`](https://github.com/NixOS/nixpkgs/commit/4e582e9f09d2c8da195d86e3faf49def6659457e)

Logs: https://github.com/MysteryBlokHed/nixpkgs-review-gha/actions/runs/44323144279/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- anki-sync-server
- anki
- ki
- mnemosyne

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- anki-sync-server
- anki
- ki
- mnemosyne

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- anki
- anki-sync-server
- ki
- mnemosyne

  :white_check_mark: 2 packages built:

- python313Packages.anki-mac-helper
- python314Packages.anki-mac-helper
