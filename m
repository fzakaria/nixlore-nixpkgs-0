From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.31.0 -> 0.32.0
Date: Sat, 27 Jun 2026 06:15:35 +0000
Message-ID: <535906.c4815568360@nixpkgs.nixlore.dev>
In-Reply-To: <535906@nixpkgs.nixlore.dev>
References: <535906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535906#issuecomment-4815568360
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535906`
Commit: [`8f4dedd2cdfb4d1c9540d871498aad1e686db18a`](https://github.com/NixOS/nixpkgs/commit/8f4dedd2cdfb4d1c9540d871498aad1e686db18a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f4dedd2cdfb4d1c9540d871498aad1e686db18a..pull/535906/head))
Merge: [`af758fa1c2d2c26c835ee11d99bc7c46224a8964`](https://github.com/NixOS/nixpkgs/commit/af758fa1c2d2c26c835ee11d99bc7c46224a8964)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28280751511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d27l6iqmdzrrghjkvgdr9453vydmmi7y-immich-go-0.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d6712wi9viy3d2asixdhvgc8jag9806a-immich-go-0.32.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ism219cn6g38szg3glfi1q3i651af3mj-immich-go-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/slav17kxa40j66hqlbviazg7sihp42dr-immich-go-0.32.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- immich-go

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- immich-go

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- immich-go

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- immich-go
