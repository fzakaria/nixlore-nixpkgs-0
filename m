From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttdl: 4.25.1 -> 6.1.1
Date: Sun, 29 Mar 2026 06:52:19 +0000
Message-ID: <504369.c4149580319@nixpkgs.nixlore.dev>
In-Reply-To: <504369@nixpkgs.nixlore.dev>
References: <504369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504369#issuecomment-4149580319
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504369`
Commit: [`e5d27c1b2be0165d6c7ce83ffd652c18f382c590`](https://github.com/NixOS/nixpkgs/commit/e5d27c1b2be0165d6c7ce83ffd652c18f382c590) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5d27c1b2be0165d6c7ce83ffd652c18f382c590..pull/504369/head))
Merge: [`414d7a450b46d4f661673bdae03b43083ac133e2`](https://github.com/NixOS/nixpkgs/commit/414d7a450b46d4f661673bdae03b43083ac133e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23703438384

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504369-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qbq5sik0mcmb2db68ck7l09nylynak8-ttdl-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504369-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kz7ibjawyj53cdz0qzhcihc4jbqaw3mk-ttdl-6.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504369-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d19ab8xqngs9ikh6hma3272yabwzscvr-ttdl-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504369-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14bvpq856cgk15paqicl45s7nkcsnnfp-ttdl-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ttdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ttdl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ttdl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ttdl
