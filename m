From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goconst: 1.10.2 -> 1.11.0
Date: Wed, 29 Jul 2026 15:11:00 +0000
Message-ID: <547114.c5119743151@nixpkgs.nixlore.dev>
In-Reply-To: <547114@nixpkgs.nixlore.dev>
References: <547114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547114#issuecomment-5119743151
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547114`
Commit: [`21b1391cde1e270b4512ca4ced156f7ae0fa981f`](https://github.com/NixOS/nixpkgs/commit/21b1391cde1e270b4512ca4ced156f7ae0fa981f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21b1391cde1e270b4512ca4ced156f7ae0fa981f..pull/547114/head))
Merge: [`698c1ed72b1cf5abbb0fb6592231e6382cb5665f`](https://github.com/NixOS/nixpkgs/commit/698c1ed72b1cf5abbb0fb6592231e6382cb5665f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30464236349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/h6imfhk8nca3gslijxmz7r0000bay26s-goconst-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2r1v3pm1i98xlkj8hjznr2kawbgqnf9i-goconst-1.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/q9fypxzprqxmpd49ax7rqrw0dfk0wbsr-goconst-1.11.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- goconst

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- goconst

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- goconst
