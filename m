From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint: 10.0.3 -> 10.1.0
Date: Mon, 23 Mar 2026 22:26:08 +0000
Message-ID: <502839.c4114112680@nixpkgs.nixlore.dev>
In-Reply-To: <502839@nixpkgs.nixlore.dev>
References: <502839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502839#issuecomment-4114112680
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502839`
Commit: [`d73eb261c4ca1cd256e7b5c486bfc1eae2b6df14`](https://github.com/NixOS/nixpkgs/commit/d73eb261c4ca1cd256e7b5c486bfc1eae2b6df14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d73eb261c4ca1cd256e7b5c486bfc1eae2b6df14..pull/502839/head))
Merge: [`3629a1c15683f652c7d4aa795f3727cf38b52249`](https://github.com/NixOS/nixpkgs/commit/3629a1c15683f652c7d4aa795f3727cf38b52249)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23462944570

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502839-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bcmhxawaqlnajybiwi78qabq3i52bxwm-eslint-10.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502839-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bb3q32llab2xpc3z74b934j5gaklmy9c-eslint-10.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502839-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hc4s5pscdlcgyr9izpasdslj0fqxcyqd-eslint-10.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502839-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d4l59zi7h92vdxdyd1vlgz5i10pgafqr-eslint-10.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- eslint

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- eslint
