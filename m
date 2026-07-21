From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshocker: 0.3.9 -> 0.3.11
Date: Tue, 21 Jul 2026 15:41:47 +0000
Message-ID: <544247.c5036040966@nixpkgs.nixlore.dev>
In-Reply-To: <544247@nixpkgs.nixlore.dev>
References: <544247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544247#issuecomment-5036040966
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 544247`
Commit: [`7a0bb42e1b34354ba4c4202f1c2f6989e66bdc1e`](https://github.com/NixOS/nixpkgs/commit/7a0bb42e1b34354ba4c4202f1c2f6989e66bdc1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a0bb42e1b34354ba4c4202f1c2f6989e66bdc1e..pull/544247/head))
Merge: [`3028a8e761f50cd1f72c942adbd4b148bacbce0b`](https://github.com/NixOS/nixpkgs/commit/3028a8e761f50cd1f72c942adbd4b148bacbce0b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29844816326/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/p71jan656gd939vd0056b38jlr5prhiz-sshocker-0.3.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/i4s5m449amp7kk78dxs14wmkxmb73nvp-sshocker-0.3.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d0kzsvn9ng4wwsc3br67h49qgph8gm6c-sshocker-0.3.11
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sshocker

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sshocker

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sshocker
