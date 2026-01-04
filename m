From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_11: 1.11.0 -> 1.11.1
Date: Sun, 04 Jan 2026 17:13:27 +0000
Message-ID: <474962.c3708260744@nixpkgs.nixlore.dev>
In-Reply-To: <474962@nixpkgs.nixlore.dev>
References: <474962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474962#issuecomment-3708260744
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474962`
Commit: [`41e1ba95c96a7e88dae6e16a8f2c9a14656f3d5d`](https://github.com/NixOS/nixpkgs/commit/41e1ba95c96a7e88dae6e16a8f2c9a14656f3d5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41e1ba95c96a7e88dae6e16a8f2c9a14656f3d5d..pull/474962/head))
Merge: [`9017a6ec7bc1433acafbb39a3dfc8449cf0268b8`](https://github.com/NixOS/nixpkgs/commit/9017a6ec7bc1433acafbb39a3dfc8449cf0268b8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696087258

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474962-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mak1h5pm3d4isjpkrll88dyy5vyn7imb-nomad-1.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474962-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mpagw0nd5kkk55mkc04nh78bqjyayvqs-nomad-1.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474962-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pyd84c03i11rsrgs891skxgrypadlbik-nomad-1.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474962-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3hl0p3m19fizkq73bc9y2g2r5xycv0nv-nomad-1.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nomad_1_11

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nomad_1_11

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nomad_1_11

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nomad_1_11
