From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: 0.61.0 -> 0.66.0
Date: Wed, 01 Jul 2026 12:58:55 +0000
Message-ID: <537378.c4855137603@nixpkgs.nixlore.dev>
In-Reply-To: <537378@nixpkgs.nixlore.dev>
References: <537378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537378#issuecomment-4855137603
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537378`
Commit: [`dae0263417bac26028cbf267e9fdb728f10a3605`](https://github.com/NixOS/nixpkgs/commit/dae0263417bac26028cbf267e9fdb728f10a3605) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dae0263417bac26028cbf267e9fdb728f10a3605..pull/537378/head))
Merge: [`a87a9ed7458d9a36b8c1145c81a1184474c3f106`](https://github.com/NixOS/nixpkgs/commit/a87a9ed7458d9a36b8c1145c81a1184474c3f106)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28517236311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/flb4qi8lajj0l2vprpxp1xw7zfgxfr7l-worktrunk-0.64.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/arspsain0x9hk4bcihqjb29fcn97izdq-worktrunk-0.64.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ymzj19kyl1dbyyxhsdfvxgih21xdcrsk-worktrunk-0.64.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y3z2ji437hzggs6v4qn91ygjpkid0l0s-worktrunk-0.64.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- worktrunk

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- worktrunk

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- worktrunk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- worktrunk
