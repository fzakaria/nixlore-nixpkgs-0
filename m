From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: 1.0.8 -> 1.0.12
Date: Tue, 16 Jun 2026 15:06:34 +0000
Message-ID: <532344.c4720259166@nixpkgs.nixlore.dev>
In-Reply-To: <532344@nixpkgs.nixlore.dev>
References: <532344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532344#issuecomment-4720259166
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532344`
Commit: [`64bb42a87ec7eab22751f5189608769be3fa064b`](https://github.com/NixOS/nixpkgs/commit/64bb42a87ec7eab22751f5189608769be3fa064b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64bb42a87ec7eab22751f5189608769be3fa064b..pull/532344/head))
Merge: [`aff992db6bf93e7862e6356d03e7ea9dc72d365d`](https://github.com/NixOS/nixpkgs/commit/aff992db6bf93e7862e6356d03e7ea9dc72d365d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27626849968/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/csvybl6k8wcwp73vin0wb3hqk7b29lqd-antigravity-cli-1.0.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g4a8vmzgxyzkpwch7m423wmyah4sir1a-antigravity-cli-1.0.9
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/linjdijfjm7hxnh6s7ca0mh56acpzpi3-antigravity-cli-1.0.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vaqkc1bbr0vvk4pn2lkndbnzkcfqpr94-antigravity-cli-1.0.9
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- antigravity-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- antigravity-cli
