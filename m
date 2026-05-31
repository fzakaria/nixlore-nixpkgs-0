From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manix: 0.8.0 -> 0.9.0
Date: Sun, 31 May 2026 23:03:25 +0000
Message-ID: <526499.c4588495759@nixpkgs.nixlore.dev>
In-Reply-To: <526499@nixpkgs.nixlore.dev>
References: <526499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526499#issuecomment-4588495759
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526499`
Commit: [`b4b37fc72f2dd75855c513a5fc2a1d3ec80d5c7b`](https://github.com/NixOS/nixpkgs/commit/b4b37fc72f2dd75855c513a5fc2a1d3ec80d5c7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4b37fc72f2dd75855c513a5fc2a1d3ec80d5c7b..pull/526499/head))
Merge: [`b631779f8349ee53a611aec126abcff175f52bb2`](https://github.com/NixOS/nixpkgs/commit/b631779f8349ee53a611aec126abcff175f52bb2)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/26726924037

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526499-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xwlvrnf1zraavsxgmvfnil1bjf8lpy14-manix-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526499-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f8hk356csvvgmbap3i8n8x4xp50c6988-manix-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526499-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zz9m5ncpjyr0a83bivh2vla3rbmyl61v-manix-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526499-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/89pqpp8bsd1mhl9idbynnf834v7n4s23-manix-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- manix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- manix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- manix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- manix
