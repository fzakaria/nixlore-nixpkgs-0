From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cewl: 5.5.2 -> 6.2.1
Date: Tue, 16 Jun 2026 15:17:26 +0000
Message-ID: <532343.c4720364221@nixpkgs.nixlore.dev>
In-Reply-To: <532343@nixpkgs.nixlore.dev>
References: <532343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532343#issuecomment-4720364221
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532343`
Commit: [`e67d4f5f3bc461b27770d658d1ef12e72398e608`](https://github.com/NixOS/nixpkgs/commit/e67d4f5f3bc461b27770d658d1ef12e72398e608) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e67d4f5f3bc461b27770d658d1ef12e72398e608..pull/532343/head))
Merge: [`faef374d9cf38bb12ec0d43c57e01709be73f941`](https://github.com/NixOS/nixpkgs/commit/faef374d9cf38bb12ec0d43c57e01709be73f941)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27627568540/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pwpx9d1rh75lp45y4p6lchpap4d3dqhk-cewl-6.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pssivqm436qq1yva4a63yz245mszrn6r-cewl-6.2.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/92p2s0jpcjd4y4lj5ghgni3l0sqym7bn-cewl-6.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8kr1k8zx3zlsmyhk6gdpq2nm9d5gjcqq-cewl-6.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- cewl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- cewl

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- cewl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- cewl
