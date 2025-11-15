From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.15.9 -> 1.16.0
Date: Sat, 15 Nov 2025 16:17:12 +0000
Message-ID: <459836.c3536639301@nixpkgs.nixlore.dev>
In-Reply-To: <459836@nixpkgs.nixlore.dev>
References: <459836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459836#issuecomment-3536639301
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459836`
Commit: [`2f33dd49cbd67ffbe8d831e997b8655195ecca50`](https://github.com/NixOS/nixpkgs/commit/2f33dd49cbd67ffbe8d831e997b8655195ecca50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f33dd49cbd67ffbe8d831e997b8655195ecca50..pull/459836/head))
Merge: [`d72a5e3d0eb74d1048533c285dd7ac6f6d6894f8`](https://github.com/NixOS/nixpkgs/commit/d72a5e3d0eb74d1048533c285dd7ac6f6d6894f8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19392113855

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459836-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xqqshd1rzvc0f6i1mlirpzbjj3ybzjn0-cargo-binstall-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459836-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pw7v2s7x79k6b739iwhahz0hnbd90cjw-cargo-binstall-1.16.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459836-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ixvk56swbvsfhvd38a9gpncwzqjn2nfw-cargo-binstall-1.16.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459836-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yd6mfkzi66nzxzxl3rfnv6icrwy0dqi7-cargo-binstall-1.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall
