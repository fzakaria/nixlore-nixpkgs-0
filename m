From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-weather: 49.0 -> 50.0
Date: Fri, 03 Apr 2026 08:52:03 +0000
Message-ID: <506137.c4182601154@nixpkgs.nixlore.dev>
In-Reply-To: <506137@nixpkgs.nixlore.dev>
References: <506137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506137#issuecomment-4182601154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506137`
Commit: [`fac5ca029f0d85a9e88a70ca189aeeeea9fc7658`](https://github.com/NixOS/nixpkgs/commit/fac5ca029f0d85a9e88a70ca189aeeeea9fc7658) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fac5ca029f0d85a9e88a70ca189aeeeea9fc7658..pull/506137/head))
Merge: [`748b3490a3c5b0c674980f4f2ff1fa4733f74508`](https://github.com/NixOS/nixpkgs/commit/748b3490a3c5b0c674980f4f2ff1fa4733f74508)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23940347111

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506137-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x92b6rsqn48kpmhdb7hgrxy914x8a0kn-gnome-weather-50.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506137-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c367hsji2yfmp9rypdwvy757h7s9lm30-gnome-weather-50.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506137-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5pfpql281s89nns8jgvn2w3c9xwp2s1z-gnome-weather-50.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506137-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p783b21ym9vqxncg9y78y5a4k74nm7jv-gnome-weather-50.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gnome-weather

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gnome-weather

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gnome-weather

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gnome-weather
