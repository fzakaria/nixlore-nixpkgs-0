From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeswitch: 1.10.12 -> 1.11.1
Date: Sun, 21 Jun 2026 11:51:49 +0000
Message-ID: <533889.c4761855395@nixpkgs.nixlore.dev>
In-Reply-To: <533889@nixpkgs.nixlore.dev>
References: <533889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533889#issuecomment-4761855395
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533889`
Commit: [`34bf0414d5fc6ea5e158dcda3fffbe71f9b07197`](https://github.com/NixOS/nixpkgs/commit/34bf0414d5fc6ea5e158dcda3fffbe71f9b07197) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34bf0414d5fc6ea5e158dcda3fffbe71f9b07197..pull/533889/head))
Merge: [`918041e8267b5fa3d355f178d10f195f46a30aaa`](https://github.com/NixOS/nixpkgs/commit/918041e8267b5fa3d355f178d10f195f46a30aaa)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27903266760/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5i5bi4w6fy7pb2bfclbbr4gzvbqdzc8j-freeswitch-1.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nax5irv6ydvkmm2l80xnljxbrgfb8rj2-freeswitch-1.11.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- freeswitch

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freeswitch

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
