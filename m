From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.7.19 -> 2025.7.28
Date: Tue, 29 Jul 2025 14:53:29 +0000
Message-ID: <429370.c3132916293@nixpkgs.nixlore.dev>
In-Reply-To: <429370@nixpkgs.nixlore.dev>
References: <429370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429370#issuecomment-3132916293
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429370`
Commit: [`67b8572515cf7de49923fc551d3879d8a616b520`](https://github.com/NixOS/nixpkgs/commit/67b8572515cf7de49923fc551d3879d8a616b520) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67b8572515cf7de49923fc551d3879d8a616b520..pull/429370/head))
Merge: [`cf0e6f3916479ad727e2aa527f903ca45b424c9f`](https://github.com/NixOS/nixpkgs/commit/cf0e6f3916479ad727e2aa527f903ca45b424c9f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16599225154

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429370-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2nnrsw2986zivkh7x830707cc64gw4p4-olivetin-2025.7.28
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429370-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hqqmmkj4g8s3h07wxik3ly5b24r5b0rx-olivetin-2025.7.28
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429370-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5jq1l05w3335wiv2cj9cjmfvz9cczm2l-olivetin-2025.7.28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin
