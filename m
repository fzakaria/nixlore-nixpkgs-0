From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppad: 20250000.3 -> 20260000.0
Date: Sun, 04 Jan 2026 18:35:23 +0000
Message-ID: <476887.c3708319562@nixpkgs.nixlore.dev>
In-Reply-To: <476887@nixpkgs.nixlore.dev>
References: <476887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476887#issuecomment-3708319562
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476887`
Commit: [`b5b1c3b6a8d80b2c440189ddd919e9cb51fee432`](https://github.com/NixOS/nixpkgs/commit/b5b1c3b6a8d80b2c440189ddd919e9cb51fee432) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5b1c3b6a8d80b2c440189ddd919e9cb51fee432..pull/476887/head))
Merge: [`9a1f3a6e39c8eee87e8a438be8f1c965e202cc72`](https://github.com/NixOS/nixpkgs/commit/9a1f3a6e39c8eee87e8a438be8f1c965e202cc72)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20697269085

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476887-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wx0wi19pdcszl7llv10ayq9zxj6wkw68-cppad-20260000.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476887-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bqcgyr68bzymxbqqs4jzk5s3zs8gx1bn-cppad-20260000.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476887-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zjg3d2gpyf83ifrhjr2mhcbdi25g4ck8-cppad-20260000.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476887-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y3vkwvww4whdbigi572jb30sgw8mgdsj-cppad-20260000.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cppad

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cppad

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cppad

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cppad
