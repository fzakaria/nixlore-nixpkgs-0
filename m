From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.5.11 -> 0.5.12
Date: Sun, 14 Jun 2026 14:27:32 +0000
Message-ID: <531614.c4702037898@nixpkgs.nixlore.dev>
In-Reply-To: <531614@nixpkgs.nixlore.dev>
References: <531614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531614#issuecomment-4702037898
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531614`
Commit: [`e21ce66d415270dd1e7c488e79fc97b2402abb2f`](https://github.com/NixOS/nixpkgs/commit/e21ce66d415270dd1e7c488e79fc97b2402abb2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e21ce66d415270dd1e7c488e79fc97b2402abb2f..pull/531614/head))
Merge: [`e2de08ebb10ee38a051b2ff7677dcdb86e6bbad9`](https://github.com/NixOS/nixpkgs/commit/e2de08ebb10ee38a051b2ff7677dcdb86e6bbad9)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27501386618/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xrifk8gczc95gbsqfpdzimc0sig6can2-treemd-0.5.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pybvhv52k45qinpixda7qdrgdlbchp8z-treemd-0.5.12
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/41fcna11krjgifnd1749kdvw7aydf3ji-treemd-0.5.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kn9lhr9r9mzbk9hpdqg7qhiz59vbfl2d-treemd-0.5.12
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- treemd

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- treemd
