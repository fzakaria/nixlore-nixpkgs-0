From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2026-08-26 -> 2026-08-29
Date: Sat, 29 Aug 2026 13:09:05 +0000
Message-ID: <557663.c5462593843@nixpkgs.nixlore.dev>
In-Reply-To: <557663@nixpkgs.nixlore.dev>
References: <557663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557663#issuecomment-5462593843
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557663`
Commit: [`b28f6d8e239594c187e5b8b8eb8d8ff50b56dd96`](https://github.com/NixOS/nixpkgs/commit/b28f6d8e239594c187e5b8b8eb8d8ff50b56dd96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b28f6d8e239594c187e5b8b8eb8d8ff50b56dd96..pull/557663/head))
Merge: [`7d0ab42df073ffab77e1ccdb86d8def5cebbb7fe`](https://github.com/NixOS/nixpkgs/commit/7d0ab42df073ffab77e1ccdb86d8def5cebbb7fe)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/33253964260/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7ps3km0yf56g9qyz1l8kwmb0nl7hrdp6-exploitdb-2026-08-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1p0mcgs9kbqx22ns4l0wmx0yvahjj8i3-exploitdb-2026-08-29
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/vkvfg5hc0cd1xbxs65mazkvkpsva8ql3-exploitdb-2026-08-29
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- exploitdb
