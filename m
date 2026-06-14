From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-mcp-server: 1.1.2 -> 1.3.0
Date: Sun, 14 Jun 2026 02:22:23 +0000
Message-ID: <531499.c4700451213@nixpkgs.nixlore.dev>
In-Reply-To: <531499@nixpkgs.nixlore.dev>
References: <531499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531499#issuecomment-4700451213
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531499`
Commit: [`a698ab77137a765340f98baa7ae4fedc6bbffaef`](https://github.com/NixOS/nixpkgs/commit/a698ab77137a765340f98baa7ae4fedc6bbffaef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a698ab77137a765340f98baa7ae4fedc6bbffaef..pull/531499/head))
Merge: [`032b2825bcedd8d04eb62727c3f0e1be287700c7`](https://github.com/NixOS/nixpkgs/commit/032b2825bcedd8d04eb62727c3f0e1be287700c7)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27485621719/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j1jzfk2am1fw20qf9548kr8vyys246z5-github-mcp-server-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g901rdvh99gs17rdzy1f8bgcrkvngh8k-github-mcp-server-1.3.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r7ccg77jpjaqvg9j2g5f5ick63krgsk1-github-mcp-server-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7xyl984sa8wxcrh8by2nx6m77nd1xf4a-github-mcp-server-1.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- github-mcp-server

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- github-mcp-server

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- github-mcp-server
