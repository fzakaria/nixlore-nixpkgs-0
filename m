From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: init at 1.8.0
Date: Wed, 22 Apr 2026 06:00:00 +0000
Message-ID: <511999.c4293926568@nixpkgs.nixlore.dev>
In-Reply-To: <511999@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999#issuecomment-4293926568
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#511999](https://github.com/NixOS/nixpkgs/pull/511999)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511999`
Commit: [`740e50d6850ab77ed644361db42652cf80b82e4f`](https://github.com/NixOS/nixpkgs/commit/740e50d6850ab77ed644361db42652cf80b82e4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/740e50d6850ab77ed644361db42652cf80b82e4f..pull/511999/head))
Merge: [`618f283f5264b2a9f531183d378d4d8b11486ac9`](https://github.com/NixOS/nixpkgs/commit/618f283f5264b2a9f531183d378d4d8b11486ac9)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/24755583283

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/whh7ysyxll831qxzp07vb55w7kn3j5nq-aube-1.0.0-beta.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5yim20p02rd2rlsmbczqa0bz30v6h1jl-aube-1.0.0-beta.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5wxdp9vsmlsjfp61hhj00rr9j5ghq7y7-aube-1.0.0-beta.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aube
