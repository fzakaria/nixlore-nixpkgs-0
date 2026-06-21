From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seconlay: 0-unstable-2026-06-09 -> 0-unstable-2026-06-18
Date: Sun, 21 Jun 2026 05:42:03 +0000
Message-ID: <533827.c4761041447@nixpkgs.nixlore.dev>
In-Reply-To: <533827@nixpkgs.nixlore.dev>
References: <533827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533827#issuecomment-4761041447
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533827`
Commit: [`c96daf0658bed262e3bf31dfa31d0c249652d48a`](https://github.com/NixOS/nixpkgs/commit/c96daf0658bed262e3bf31dfa31d0c249652d48a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c96daf0658bed262e3bf31dfa31d0c249652d48a..pull/533827/head))
Merge: [`02b3e3e656dfccfa37068c831f38d6b8ea128d10`](https://github.com/NixOS/nixpkgs/commit/02b3e3e656dfccfa37068c831f38d6b8ea128d10)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894748674/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sicjx4lmg1pm46kg3ya1gjz6cri4razm-seconlay-0-unstable-2026-06-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4v8livkxapwznxymadlgq8ipk6l46qvk-seconlay-0-unstable-2026-06-18
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- seconlay

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- seconlay

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
