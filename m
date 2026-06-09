From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.29.7 -> 2026.6.0
Date: Tue, 09 Jun 2026 14:39:06 +0000
Message-ID: <529941.c4660890030@nixpkgs.nixlore.dev>
In-Reply-To: <529941@nixpkgs.nixlore.dev>
References: <529941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529941#issuecomment-4660890030
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529941`
Commit: [`ad11435c33811a01af799dc0da170dc5e10a14ed`](https://github.com/NixOS/nixpkgs/commit/ad11435c33811a01af799dc0da170dc5e10a14ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad11435c33811a01af799dc0da170dc5e10a14ed..pull/529941/head))
Merge: [`6b5f2b03c6f1f74db525cb994e7219b8ec4599dd`](https://github.com/NixOS/nixpkgs/commit/6b5f2b03c6f1f74db525cb994e7219b8ec4599dd)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27213458320

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529941-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h7qknr3bk62d8jhb9adikvhrkyr0157d-blackfire-2026.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529941-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yvrg2jc5zf0kc2ysarydb4p8ppgzxg7w-blackfire-2026.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529941-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cqk022rcdhxq6k9wzx7awjca3ljs1ghs-blackfire-2026.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529941-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/alnqgijfaqfl1dzx6pq98m1860r9xpb0-blackfire-2026.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blackfire

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blackfire

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- blackfire

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- blackfire
