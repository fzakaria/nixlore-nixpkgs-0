From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.52.4 -> 0.53.1
Date: Mon, 22 Dec 2025 15:12:33 +0000
Message-ID: <473263.c3682477609@nixpkgs.nixlore.dev>
In-Reply-To: <473263@nixpkgs.nixlore.dev>
References: <473263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473263#issuecomment-3682477609
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473263`
Commit: [`8ad62f328115f4df65de705ef223f3fac20f0efc`](https://github.com/NixOS/nixpkgs/commit/8ad62f328115f4df65de705ef223f3fac20f0efc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ad62f328115f4df65de705ef223f3fac20f0efc..pull/473263/head))
Merge: [`843793184d7e07fe67f85f80afdb6456f6be8002`](https://github.com/NixOS/nixpkgs/commit/843793184d7e07fe67f85f80afdb6456f6be8002)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20435626462

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473263-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/jdxczdpcm345m1d180g0irv3dmaghd11-anytype-heart-0.44.0-nightly.20251220.1 \
  /nix/store/i268cqvqfv1cp7i5paqizbw2xbaw8z1m-anytype-0.53.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473263-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/g9dp7pn3mzfg113zgcj5ic3i7azzvsd6-anytype-0.53.1 \
  /nix/store/rlqhxq1zp2shh7wr3zyny6ldrh4086r9-anytype-heart-0.44.0-nightly.20251220.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
