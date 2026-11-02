From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] anki: 25.09.4 -> 26.09.3
Date: Mon, 02 Nov 2026 22:20:51 +0000
Message-ID: <582429.c6589935088@nixpkgs.nixlore.dev>
In-Reply-To: <582429@nixpkgs.nixlore.dev>
References: <582429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582429#issuecomment-6589935088
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 582429`
Commit: [`e1761dee4587088290c0986a99d748e337b54473`](https://github.com/NixOS/nixpkgs/commit/e1761dee4587088290c0986a99d748e337b54473) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1761dee4587088290c0986a99d748e337b54473..pull/582429/head))
Merge: [`900f40916bad77a76f5327452364b111a639e542`](https://github.com/NixOS/nixpkgs/commit/900f40916bad77a76f5327452364b111a639e542)

Logs: https://github.com/MysteryBlokHed/nixpkgs-review-gha/actions/runs/41532807196/attempts/1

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
