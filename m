From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: 3.0.3 -> 3.0.4
Date: Fri, 15 May 2026 01:28:00 +0000
Message-ID: <520282.c4456077179@nixpkgs.nixlore.dev>
In-Reply-To: <520282@nixpkgs.nixlore.dev>
References: <520282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520282#issuecomment-4456077179
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520282`
Commit: [`0c99626da10b2f8e55791afa1fb8ba7a80b271a4`](https://github.com/NixOS/nixpkgs/commit/0c99626da10b2f8e55791afa1fb8ba7a80b271a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c99626da10b2f8e55791afa1fb8ba7a80b271a4..pull/520282/head))
Merge: [`5b10f33def115565f4cde1332c442bdccd710bbf`](https://github.com/NixOS/nixpkgs/commit/5b10f33def115565f4cde1332c442bdccd710bbf)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25894948966

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520282-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rppbvs8a88k7p1d976is6l4r0xdcrvjw-browser-sync-3.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520282-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jnnhv04bgpqc5kg8h2m1wiga2kvvmjv4-browser-sync-3.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520282-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8rsjyrpq5bc5mkzz1477dc31wkgscxzi-browser-sync-3.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520282-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ckxag6v7zgxgnhkhibmccjn1k3vsckln-browser-sync-3.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- browser-sync

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- browser-sync

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- browser-sync

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- browser-sync
