From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.0 -> 1.21.3
Date: Wed, 23 Jul 2025 17:53:18 +0000
Message-ID: <427817.c3109572176@nixpkgs.nixlore.dev>
In-Reply-To: <427817@nixpkgs.nixlore.dev>
References: <427817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427817#issuecomment-3109572176
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427817`
Commit: [`9c69918b5663c65b432b0964e1cbc3c79aefc731`](https://github.com/NixOS/nixpkgs/commit/9c69918b5663c65b432b0964e1cbc3c79aefc731) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c69918b5663c65b432b0964e1cbc3c79aefc731..pull/427817/head))
Merge: [`57d0a9d3d8b100af269baafadea69649fafa1a1f`](https://github.com/NixOS/nixpkgs/commit/57d0a9d3d8b100af269baafadea69649fafa1a1f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16477874303

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427817-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lnc73s9s0ncxbkawpi398i26gwbwzp5l-anubis-1.21.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427817-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/szyjbjp0dznxbzgsv20yyjpciikmvs1z-anubis-1.21.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427817-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5alszsf3aqj90qnz7c8cga5vi83k5bgs-anubis-1.21.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis
