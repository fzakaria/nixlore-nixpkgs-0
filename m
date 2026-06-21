From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantus: 0.6.7 -> 0.6.8
Date: Sun, 21 Jun 2026 05:19:37 +0000
Message-ID: <533810.c4760998871@nixpkgs.nixlore.dev>
In-Reply-To: <533810@nixpkgs.nixlore.dev>
References: <533810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533810#issuecomment-4760998871
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533810`
Commit: [`8971561fb3f7e0346f597e7c7bf7c183899d40e2`](https://github.com/NixOS/nixpkgs/commit/8971561fb3f7e0346f597e7c7bf7c183899d40e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8971561fb3f7e0346f597e7c7bf7c183899d40e2..pull/533810/head))
Merge: [`0b6acb59660dfbbea37ecf7615e072cb532dca1a`](https://github.com/NixOS/nixpkgs/commit/0b6acb59660dfbbea37ecf7615e072cb532dca1a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894336631/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n929084png1ydgilciky2zww0nlr2w96-cantus-0.6.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1cbnn6yi6ms89y5whsjr4w5ppxnw411m-cantus-0.6.8
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- cantus

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- cantus

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
