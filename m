From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendkim: 2.11.0-Beta2 -> 2.11.0-Beta2-unstable-2026-07-23
Date: Sun, 14 Jun 2026 11:39:01 +0000
Message-ID: <531592.c4701627991@nixpkgs.nixlore.dev>
In-Reply-To: <531592@nixpkgs.nixlore.dev>
References: <531592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531592#issuecomment-4701627991
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531592`
Commit: [`889f25c3c6adad9271c9ec2939b11db1dbc2e2e6`](https://github.com/NixOS/nixpkgs/commit/889f25c3c6adad9271c9ec2939b11db1dbc2e2e6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/889f25c3c6adad9271c9ec2939b11db1dbc2e2e6..pull/531592/head))
Merge: [`2b6c6034319784b7b35f5fd4e72a613574f1aaac`](https://github.com/NixOS/nixpkgs/commit/2b6c6034319784b7b35f5fd4e72a613574f1aaac)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27497449975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6vq6s1himga347jmnp3drjcjqh1ws6nm-opendkim-2.11.0-Beta2-unstable-2026-06-06
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/26gsv3paf4rxqkyc8w8izrkpmfnljn6k-opendkim-2.11.0-Beta2-unstable-2026-06-06
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ph2jnlvqvkj0x8ywyzfzy0xxqvnkyapd-opendkim-2.11.0-Beta2-unstable-2026-06-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kniaszr239r27az87v0rk1zh2qdpsayd-opendkim-2.11.0-Beta2-unstable-2026-06-06
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- opendkim

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- opendkim

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- opendkim

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- opendkim
