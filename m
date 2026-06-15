From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: 0.17.1 -> 0.18.0
Date: Mon, 15 Jun 2026 06:01:43 +0000
Message-ID: <531884.c4705008029@nixpkgs.nixlore.dev>
In-Reply-To: <531884@nixpkgs.nixlore.dev>
References: <531884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531884#issuecomment-4705008029
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531884`
Commit: [`8d3bc2ec905e65f268daacbfbbc730aec6f7b5fc`](https://github.com/NixOS/nixpkgs/commit/8d3bc2ec905e65f268daacbfbbc730aec6f7b5fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d3bc2ec905e65f268daacbfbbc730aec6f7b5fc..pull/531884/head))
Merge: [`a99e5a15d684684e6d4565f7655e97f5298fb80b`](https://github.com/NixOS/nixpkgs/commit/a99e5a15d684684e6d4565f7655e97f5298fb80b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27526753328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gwimwlpl2d8lrgb86zqzf9c9smf7f5c4-athens-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g3rfg2rr0kd3n1f3c9m2g10v2gl0fj7h-athens-0.18.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rkcndql5vzgnpbhy73kadqh9pjww8yj4-athens-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5ddyry63h7gbjpplvgslsj2brijyn2x2-athens-0.18.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- athens

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- athens

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- athens

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- athens
