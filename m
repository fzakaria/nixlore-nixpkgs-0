From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rojo: 7.6.1 -> 7.7.0
Date: Thu, 02 Jul 2026 07:03:00 +0000
Message-ID: <537674.c4863054173@nixpkgs.nixlore.dev>
In-Reply-To: <537674@nixpkgs.nixlore.dev>
References: <537674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537674#issuecomment-4863054173
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537674`
Commit: [`0a0a3772ca5f9b97ceee75d20f50f15b0b58d534`](https://github.com/NixOS/nixpkgs/commit/0a0a3772ca5f9b97ceee75d20f50f15b0b58d534) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a0a3772ca5f9b97ceee75d20f50f15b0b58d534..pull/537674/head))
Merge: [`57af81ccf8cf8f82efd638d9afe0c52f19a8ddbe`](https://github.com/NixOS/nixpkgs/commit/57af81ccf8cf8f82efd638d9afe0c52f19a8ddbe)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28571141108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qca80rihvw8mz3azfkzfrfd95q4z96k5-rojo-7.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1zimaq0gvdmifc40ixrmqyn9dn1gia15-rojo-7.7.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x01kzphg3flfbazbhl7rxdzminsl4yi0-rojo-7.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ah6yb8q636cg6j0rxp9r4hgg1fba9ys1-rojo-7.7.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rojo

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rojo

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rojo

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rojo
