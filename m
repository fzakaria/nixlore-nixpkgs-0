From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bsky-cli: 0.0.79 -> 0.0.81
Date: Sun, 14 Jun 2026 10:38:03 +0000
Message-ID: <531608.c4701485805@nixpkgs.nixlore.dev>
In-Reply-To: <531608@nixpkgs.nixlore.dev>
References: <531608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531608#issuecomment-4701485805
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531608`
Commit: [`d8a9a3d5cbb3ac3010ad2e9cebbae0606af79f59`](https://github.com/NixOS/nixpkgs/commit/d8a9a3d5cbb3ac3010ad2e9cebbae0606af79f59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8a9a3d5cbb3ac3010ad2e9cebbae0606af79f59..pull/531608/head))
Merge: [`3434190b3b78c76c53f6dd919f41efe6c3995dff`](https://github.com/NixOS/nixpkgs/commit/3434190b3b78c76c53f6dd919f41efe6c3995dff)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27495915744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/dyxi7nxg936bfmwagpkz5qbk7qb2qssf-bsky-cli-0.0.81
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fk6nqlz7dahar63d0fjga30y25q03dca-bsky-cli-0.0.81
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qxa0sfx5rrcj9h8sl5mqvb29k0pd73dv-bsky-cli-0.0.81
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qzflh8vsnrdbwmsb1gcfj7r6wmf3jk5z-bsky-cli-0.0.81
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bsky-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bsky-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- bsky-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- bsky-cli
