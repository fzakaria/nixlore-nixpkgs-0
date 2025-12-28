From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] yarn2nix-moretea: update dependencies for yarn2nix
Date: Sun, 28 Dec 2025 23:02:39 +0000
Message-ID: <474897.c3695118411@nixpkgs.nixlore.dev>
In-Reply-To: <474897@nixpkgs.nixlore.dev>
References: <474897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474897#issuecomment-3695118411
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474897`
Commit: [`1536ff59f72cc3cc4ea3dd42a3bbad3bd2ca2e7a`](https://github.com/NixOS/nixpkgs/commit/1536ff59f72cc3cc4ea3dd42a3bbad3bd2ca2e7a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1536ff59f72cc3cc4ea3dd42a3bbad3bd2ca2e7a..pull/474897/head))
Merge: [`4cfca42b1fc990a5370c57106bef70efe9247fba`](https://github.com/NixOS/nixpkgs/commit/4cfca42b1fc990a5370c57106bef70efe9247fba)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20560680987

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474897-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5ds8i459wrph6wnm5avqz62k293507xx-yarn2nix-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474897-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q63dl5z2vp7agc8a3g5zk1fnarjgcfs5-yarn2nix-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474897-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/i3i3w4pzvx4fr2lfpjkb1i3w4f3lknma-yarn2nix-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474897-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kd3gvnlbvin460f9vp05bgm7cfrzxhha-yarn2nix-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yarn2nix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yarn2nix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yarn2nix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- yarn2nix
