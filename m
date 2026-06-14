From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inputplumber: 0.77.3 -> 0.77.5
Date: Sun, 14 Jun 2026 11:26:10 +0000
Message-ID: <531597.c4701599146@nixpkgs.nixlore.dev>
In-Reply-To: <531597@nixpkgs.nixlore.dev>
References: <531597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531597#issuecomment-4701599146
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531597`
Commit: [`386cc593dae0d13a83e5a616a9c5456c49b9c86b`](https://github.com/NixOS/nixpkgs/commit/386cc593dae0d13a83e5a616a9c5456c49b9c86b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/386cc593dae0d13a83e5a616a9c5456c49b9c86b..pull/531597/head))
Merge: [`f1c68e9b8fb6ad89a9cc2d16275c8327e8bdf8ae`](https://github.com/NixOS/nixpkgs/commit/f1c68e9b8fb6ad89a9cc2d16275c8327e8bdf8ae)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27497044600/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v14xzldh9zkjp4hv0pi1b1y513bp5ikn-inputplumber-0.77.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rs1ksjbyvmplxkrdskyfjlq543gmlnzf-inputplumber-0.77.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- inputplumber

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- inputplumber

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
