From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.2.11 -> 6.2.12
Date: Thu, 07 Aug 2025 00:52:25 +0000
Message-ID: <431633.c3162053586@nixpkgs.nixlore.dev>
In-Reply-To: <431633@nixpkgs.nixlore.dev>
References: <431633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431633#issuecomment-3162053586
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 431633`
Commit: [`299e4f14bd9170f40ea4e9d0bd7a9e9c22ee0dfe`](https://github.com/NixOS/nixpkgs/commit/299e4f14bd9170f40ea4e9d0bd7a9e9c22ee0dfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/299e4f14bd9170f40ea4e9d0bd7a9e9c22ee0dfe..pull/431633/head))
Merge: [`31c6d4b8942e0d52c4f007243d7f31774b899d34`](https://github.com/NixOS/nixpkgs/commit/31c6d4b8942e0d52c4f007243d7f31774b899d34)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16792136291

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431633-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0xqc4kskgjzqs4zl1yk1s2z8kxxklbpq-chhoto-url-6.2.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-431633-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vn6974zjf23dh5w1s0qv7713yfbcz5p6-chhoto-url-6.2.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-431633-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8m1758a6zr6bby44ndy2pw46p6jgk157-chhoto-url-6.2.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
