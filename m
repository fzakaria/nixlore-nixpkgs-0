From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-tile: fix compilation error caused by deprecated setuptools parameter
Date: Sat, 08 Aug 2026 06:44:12 +0000
Message-ID: <550404.c5224977243@nixpkgs.nixlore.dev>
In-Reply-To: <550404@nixpkgs.nixlore.dev>
References: <550404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550404#issuecomment-5224977243
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550404 --extra-nixpkgs-config '{ cudaSupport = true; allowBroken = true; allowUnfree = true; }'`
Commit: `3e4809ea51f6a731bb00c8600b3ddb488285cb7c`

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.cuda-tile
- python314Packages.cuda-tile
- tests.config-nix-unit
