From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterircd: 0.29.0 -> 0.30.0
Date: Thu, 25 Jun 2026 08:25:21 +0000
Message-ID: <535184.c4797277960@nixpkgs.nixlore.dev>
In-Reply-To: <535184@nixpkgs.nixlore.dev>
References: <535184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535184#issuecomment-4797277960
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535184`
Commit: [`418a30d3e87d51384b84538953e3c18337225efc`](https://github.com/NixOS/nixpkgs/commit/418a30d3e87d51384b84538953e3c18337225efc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/418a30d3e87d51384b84538953e3c18337225efc..pull/535184/head))
Merge: [`7593211625042fa1c227c4bc043e62ca1bd7508d`](https://github.com/NixOS/nixpkgs/commit/7593211625042fa1c227c4bc043e62ca1bd7508d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28156606952/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1amnihyqj0xyg03pr7l39p7xc635lmrp-matterircd-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qp6dxamib0yyv43x7jva8qilj0z5qw06-matterircd-0.30.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vzfgzgmnkfj1spig069k2l75sz15bj33-matterircd-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7129sry699xh0i0bg5n38v1i6b0gdrhy-matterircd-0.30.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- matterircd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- matterircd

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- matterircd

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- matterircd
