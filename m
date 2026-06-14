From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nom: 3.3.1 -> 3.3.2
Date: Sun, 14 Jun 2026 03:29:32 +0000
Message-ID: <531544.c4700579315@nixpkgs.nixlore.dev>
In-Reply-To: <531544@nixpkgs.nixlore.dev>
References: <531544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531544#issuecomment-4700579315
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531544`
Commit: [`5ee76b74ad9f575b7b54d8a94bec609f40d5cd37`](https://github.com/NixOS/nixpkgs/commit/5ee76b74ad9f575b7b54d8a94bec609f40d5cd37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ee76b74ad9f575b7b54d8a94bec609f40d5cd37..pull/531544/head))
Merge: [`13d8477bc5d79051c63cb72a273d1c034a77f0f8`](https://github.com/NixOS/nixpkgs/commit/13d8477bc5d79051c63cb72a273d1c034a77f0f8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27486947587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xccdpxii9rkynfgliiryscz2lir6za88-nom-3.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ximr3l810nls0gbvvbns7sycdzcskhrr-nom-3.3.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/whn4w23f2djvf37g58lmj0w43zwv0cz9-nom-3.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wbhk8aivyl1bga9n39birisv6vq5w1pz-nom-3.3.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nom

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nom

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nom

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nom
