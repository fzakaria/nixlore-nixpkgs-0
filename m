From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansel: 0-unstable-2026-06-04 -> 0-unstable-2026-06-13
Date: Sun, 14 Jun 2026 11:49:12 +0000
Message-ID: <531543.c4701651311@nixpkgs.nixlore.dev>
In-Reply-To: <531543@nixpkgs.nixlore.dev>
References: <531543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531543#issuecomment-4701651311
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531543`
Commit: [`ad5b67a20eaa6120e574d5f621319a3865a789ef`](https://github.com/NixOS/nixpkgs/commit/ad5b67a20eaa6120e574d5f621319a3865a789ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad5b67a20eaa6120e574d5f621319a3865a789ef..pull/531543/head))
Merge: [`e9a68eabdc129f0f66d0cf5a9927829cf855db5b`](https://github.com/NixOS/nixpkgs/commit/e9a68eabdc129f0f66d0cf5a9927829cf855db5b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27497648647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/57wrg3xdb9acv9pr80jywsxcqzkvdghr-ansel-0-unstable-2026-06-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/px099iw5hfjdhkv67w94nanzmblkvq2k-ansel-0-unstable-2026-06-13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ansel

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ansel

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
