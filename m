From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cuda-tile: fix build with newer python
Date: Sat, 08 Aug 2026 11:43:56 +0000
Message-ID: <550175.c5225952331@nixpkgs.nixlore.dev>
In-Reply-To: <550175@nixpkgs.nixlore.dev>
References: <550175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550175#issuecomment-5225952331
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550175 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `42a2bdd3bf49948556cd974631943eeed7269d1f`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.cuda-tile
- python314Packages.cuda-tile
- tests.config-nix-unit
