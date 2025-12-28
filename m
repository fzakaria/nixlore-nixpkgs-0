From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: 0.7.1 -> 0.8.0
Date: Sun, 28 Dec 2025 04:45:39 +0000
Message-ID: <474716.c3694451253@nixpkgs.nixlore.dev>
In-Reply-To: <474716@nixpkgs.nixlore.dev>
References: <474716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474716#issuecomment-3694451253
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474716`
Commit: [`b257d65f9633d7d11ff5fab3c6c0c90fb13095ff`](https://github.com/NixOS/nixpkgs/commit/b257d65f9633d7d11ff5fab3c6c0c90fb13095ff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b257d65f9633d7d11ff5fab3c6c0c90fb13095ff..pull/474716/head))
Merge: [`6559423faeb69729468de2c63a5428a503d7211c`](https://github.com/NixOS/nixpkgs/commit/6559423faeb69729468de2c63a5428a503d7211c)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20548785664

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474716-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/g7i8ygfjaz17a2hpkl5dgs4ibmd8yhf5-wasm-language-tools-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474716-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hrkvmkgfbpsr2ay6ldwsdh36i3cwbvwd-wasm-language-tools-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474716-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/icwiks0snnxyd9r5wggfr0222chwdhnr-wasm-language-tools-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474716-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/dqilzqkn1s4racs9gzy7jwv3xssk6fbx-wasm-language-tools-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wasm-language-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wasm-language-tools

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wasm-language-tools

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- wasm-language-tools
