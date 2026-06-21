From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.ibm-cloud_ibm: 2.2.2 -> 2.3.0
Date: Sun, 21 Jun 2026 06:19:48 +0000
Message-ID: <533798.c4761113680@nixpkgs.nixlore.dev>
In-Reply-To: <533798@nixpkgs.nixlore.dev>
References: <533798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533798#issuecomment-4761113680
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533798`
Commit: [`29de3352afe6db944d1833badee633777f97afec`](https://github.com/NixOS/nixpkgs/commit/29de3352afe6db944d1833badee633777f97afec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29de3352afe6db944d1833badee633777f97afec..pull/533798/head))
Merge: [`169fbaf7b24dd4af485ee5ebe0f57047ca39c021`](https://github.com/NixOS/nixpkgs/commit/169fbaf7b24dd4af485ee5ebe0f57047ca39c021)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895550969/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wzz844xsmmfpljcf7n2jprr3smnb663q-terraform-provider-ibm-2.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0ns341q8v6b75y6rr8skghp90gz3631q-terraform-provider-ibm-2.3.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/skis6sl51knxjzypqsrfsw3qfsvnq282-terraform-provider-ibm-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k653l4a1mhnlkzc1gkwlcda0l1vzfqnw-terraform-provider-ibm-2.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- terraform-providers.ibm-cloud_ibm

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- terraform-providers.ibm-cloud_ibm

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- terraform-providers.ibm-cloud_ibm

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- terraform-providers.ibm-cloud_ibm
