From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"python3Packages.cuda-tile:_fix_compilat?= =?utf-8?q?ion_error_caused_by_de=E2=80=A6?=
Date: Sun, 09 Aug 2026 18:05:50 +0000
Message-ID: <550856.c5232966946@nixpkgs.nixlore.dev>
In-Reply-To: <550856@nixpkgs.nixlore.dev>
References: <550856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550856#issuecomment-5232966946
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550856 --extra-nixpkgs-config '{ cudaSupport = true; allowBroken = true; allowUnfree = true; }'`
Commit: `abb8a9f7e746c572a5cdb4066929fc9476708db4`

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.cuda-tile
- python314Packages.cuda-tile
- tests.config-nix-unit
