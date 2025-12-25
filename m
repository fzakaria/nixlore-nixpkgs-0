From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcdiag: 0.5.9 -> 0.5.10
Date: Thu, 25 Dec 2025 17:29:20 +0000
Message-ID: <474146.c3691622727@nixpkgs.nixlore.dev>
In-Reply-To: <474146@nixpkgs.nixlore.dev>
References: <474146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474146#issuecomment-3691622727
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474146`
Commit: [`538b376e3c554e36a6b516e0fc397dc3d20da9a0`](https://github.com/NixOS/nixpkgs/commit/538b376e3c554e36a6b516e0fc397dc3d20da9a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/538b376e3c554e36a6b516e0fc397dc3d20da9a0..pull/474146/head))
Merge: [`5fa5958bc308293ef348e34bd403dcf360c8830b`](https://github.com/NixOS/nixpkgs/commit/5fa5958bc308293ef348e34bd403dcf360c8830b)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20508464756

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474146-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/a2lp1f8ac937nxg1dy57x5v0v64x697a-hcdiag-0.5.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474146-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/sdciqigd672jzrqj3s6w10wcc7kr04y3-hcdiag-0.5.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474146-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/vwpzb6fdk7cg65rs51cx5z7qhxdqwmwz-hcdiag-0.5.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474146-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/i1kwfkyja5kfr963jc1g5f79pwvz3jh0-hcdiag-0.5.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hcdiag

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hcdiag

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hcdiag

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hcdiag
