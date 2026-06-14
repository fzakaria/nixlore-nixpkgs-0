From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: 3.9.3 -> 3.9.4
Date: Sun, 14 Jun 2026 10:34:42 +0000
Message-ID: <531550.c4701478370@nixpkgs.nixlore.dev>
In-Reply-To: <531550@nixpkgs.nixlore.dev>
References: <531550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531550#issuecomment-4701478370
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531550`
Commit: [`83dafd17f01c8ae20261acd895ad416fe6172914`](https://github.com/NixOS/nixpkgs/commit/83dafd17f01c8ae20261acd895ad416fe6172914) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83dafd17f01c8ae20261acd895ad416fe6172914..pull/531550/head))
Merge: [`bdefa2064153a89d7c14b683ea068631d3178c87`](https://github.com/NixOS/nixpkgs/commit/bdefa2064153a89d7c14b683ea068631d3178c87)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27495651074/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pnxkr78m30xyl5ri387p5j3cj3qz958d-motrix-next-3.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/50717wp04d56l09ni7wvxh8cw3g9mip4-motrix-next-3.9.4
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2cg3irxxafnm4mbc621q1b5bgy0g3690-motrix-next-3.9.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v2ma5pmm9684cc1j8875sd226067s9c4-motrix-next-3.9.4
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- motrix-next

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- motrix-next

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- motrix-next

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- motrix-next
