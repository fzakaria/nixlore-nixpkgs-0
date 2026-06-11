From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vwifi: 6.3-unstable-2025-02-04 -> 7.1; move to CMake
Date: Thu, 11 Jun 2026 04:40:53 +0000
Message-ID: <530586.c4677235112@nixpkgs.nixlore.dev>
In-Reply-To: <530586@nixpkgs.nixlore.dev>
References: <530586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530586#issuecomment-4677235112
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 530586`
Commit: [`809df45b785db25c57d61466b92d35db0ecb4794`](https://github.com/NixOS/nixpkgs/commit/809df45b785db25c57d61466b92d35db0ecb4794) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/809df45b785db25c57d61466b92d35db0ecb4794..pull/530586/head))
Merge: [`8ef69ddf84b1fbd349973167cdd4409cb61424ff`](https://github.com/NixOS/nixpkgs/commit/8ef69ddf84b1fbd349973167cdd4409cb61424ff)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27324182485/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1v0a3j5rbbaxc88wcnrbm4svs15x7skr-vwifi-7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/54bwja4bfc84nw2cmd4yhb5pb5i6mq80-vwifi-7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vwifi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vwifi
