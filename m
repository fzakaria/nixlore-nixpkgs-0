From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stardust-xr-gravity: 0.51.1 -> 0.52.0
Date: Wed, 21 Oct 2026 07:01:17 +0000
Message-ID: <570594.c6310104261@nixpkgs.nixlore.dev>
In-Reply-To: <570594@nixpkgs.nixlore.dev>
References: <570594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570594#issuecomment-6310104261
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570594`
Commit: [`d89b5232f40040033de959e93af007cfec9d7ace`](https://github.com/NixOS/nixpkgs/commit/d89b5232f40040033de959e93af007cfec9d7ace) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d89b5232f40040033de959e93af007cfec9d7ace..pull/570594/head))
Merge: [`50df74e8d57a2cd926c0f1f468a2fca3ae4bdc4d`](https://github.com/NixOS/nixpkgs/commit/50df74e8d57a2cd926c0f1f468a2fca3ae4bdc4d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39558599346/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yqwhvln2q84jhxs730zg3rl9i2nsiq8v-stardust-xr-gravity-0.52.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vwm7cix76pqyi3jw6qz8v9553hjzzmhs-stardust-xr-gravity-0.52.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stardust-xr-gravity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stardust-xr-gravity

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- stardust-xr-gravity
