From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.91.5 -> 0.93.0
Date: Sat, 01 Nov 2025 18:07:28 +0000
Message-ID: <457581.c3476634976@nixpkgs.nixlore.dev>
In-Reply-To: <457581@nixpkgs.nixlore.dev>
References: <457581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457581#issuecomment-3476634976
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 457581`
Commit: [`8a16eae65f4e7dda17d6b7c9ce566c7b5263e245`](https://github.com/NixOS/nixpkgs/commit/8a16eae65f4e7dda17d6b7c9ce566c7b5263e245) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a16eae65f4e7dda17d6b7c9ce566c7b5263e245..pull/457581/head))
Merge: [`91cdca288e3e8dff314c54372f024ffc27987b6e`](https://github.com/NixOS/nixpkgs/commit/91cdca288e3e8dff314c54372f024ffc27987b6e)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19000382334

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457581-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/57ycqva6slhmc031bv7nbifjdcivzhc0-terragrunt-0.93.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-457581-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/p6j802c837n3jfzls56x1832r8dkjny1-terragrunt-0.93.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457581-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f9z3rxb9jsdxcpyl54vvw46zjlslmrmr-terragrunt-0.93.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-457581-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/w46z3mb951b5fvglfk5wlyhwfj4x378m-terragrunt-0.93.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terragrunt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terragrunt

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terragrunt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- terragrunt
