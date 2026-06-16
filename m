From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giada: 1.4.2 -> 1.5.0
Date: Tue, 16 Jun 2026 14:34:18 +0000
Message-ID: <532321.c4719921491@nixpkgs.nixlore.dev>
In-Reply-To: <532321@nixpkgs.nixlore.dev>
References: <532321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532321#issuecomment-4719921491
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 532321`
Commit: [`834eeb28b187f4e7f181596a0931a0a0f66b0468`](https://github.com/NixOS/nixpkgs/commit/834eeb28b187f4e7f181596a0931a0a0f66b0468) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/834eeb28b187f4e7f181596a0931a0a0f66b0468..pull/532321/head))
Merge: [`6e8a0dcb7fd4b4876d2841d2e5feac82624ece34`](https://github.com/NixOS/nixpkgs/commit/6e8a0dcb7fd4b4876d2841d2e5feac82624ece34)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27624011318/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hvbcmhkx8p01gnmqxh63r41biygcb1mq-giada-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/678yyz60fg9ashxwmq89j1m78g2divk1-giada-1.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- giada

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- giada

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
