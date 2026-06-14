From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidcsv: 8.97 -> 8.99
Date: Sun, 14 Jun 2026 13:54:48 +0000
Message-ID: <531654.c4701957905@nixpkgs.nixlore.dev>
In-Reply-To: <531654@nixpkgs.nixlore.dev>
References: <531654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531654#issuecomment-4701957905
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531654`
Commit: [`5b8ebc5663b20d9da87e0ba42631e124f12102cf`](https://github.com/NixOS/nixpkgs/commit/5b8ebc5663b20d9da87e0ba42631e124f12102cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b8ebc5663b20d9da87e0ba42631e124f12102cf..pull/531654/head))
Merge: [`5d8ebc112297b48fdf14ee5b9a9449683ccb6290`](https://github.com/NixOS/nixpkgs/commit/5d8ebc112297b48fdf14ee5b9a9449683ccb6290)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27500859888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vl4z7gr7l89n7wdpya6pmqhs63mpksld-rapidcsv-8.99
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/00jw644r0dp91cdg2x7j3v7ymd6rdhgv-rapidcsv-8.99
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l9i32xi772v5psm6gar8jzi6vn1sdzgm-rapidcsv-8.99
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/b0a4mwh16k50q6gbcz8r6bgf43x797gw-rapidcsv-8.99
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rapidcsv

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rapidcsv

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rapidcsv

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rapidcsv
