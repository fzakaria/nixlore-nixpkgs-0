From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: 0-unstable-2026-09-20 -> 0-unstable-2026-09-28
Date: Sun, 04 Oct 2026 14:54:45 +0000
Message-ID: <569120.c5981289704@nixpkgs.nixlore.dev>
In-Reply-To: <569120@nixpkgs.nixlore.dev>
References: <569120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569120#issuecomment-5981289704
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`771b17e`](https://github.com/Defelo/nixpkgs-review-gha/commit/771b17eef85a04b7741b1d53e2addd6a8f446872))

Command: `nixpkgs-review pr 569120 --tests --build-args='-j1'`
Commit: [`598b0b705233a292456d341d4135f43d9df90272`](https://github.com/NixOS/nixpkgs/commit/598b0b705233a292456d341d4135f43d9df90272) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/598b0b705233a292456d341d4135f43d9df90272..pull/569120/head))
Merge: [`da1aca7ad590d2e1dab63b7c2c307a6ca5a10d17`](https://github.com/NixOS/nixpkgs/commit/da1aca7ad590d2e1dab63b7c2c307a6ca5a10d17)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37210922065/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g9ih4bif3ya679hgwfrgnqjzp1m1yg5l-par-lang-0-unstable-2026-09-28
```
---
### `aarch64-linux`
:white_check_mark: 1 package built:

- par-lang
