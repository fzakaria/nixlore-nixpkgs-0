From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 0.11.4-etke54 -> 1.1.0
Date: Tue, 07 Apr 2026 17:45:05 +0000
Message-ID: <506270.c4201077162@nixpkgs.nixlore.dev>
In-Reply-To: <506270@nixpkgs.nixlore.dev>
References: <506270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506270#issuecomment-4201077162
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506270`
Commit: [`7ff7e9fd797626a6d597fd1f5b88145330ffe676`](https://github.com/NixOS/nixpkgs/commit/7ff7e9fd797626a6d597fd1f5b88145330ffe676) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ff7e9fd797626a6d597fd1f5b88145330ffe676..pull/506270/head))
Merge: [`3b4810852c3b5a13445e1c453deefdec9134c554`](https://github.com/NixOS/nixpkgs/commit/3b4810852c3b5a13445e1c453deefdec9134c554)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24095548288

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506270-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/na9ljrjsjq51qn55zrdkw76xph7kwj59-ketesa-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506270-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8hpbzp5wqs8k8hg6jjah1c95ikzmidpi-ketesa-1.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506270-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bx7j2wd9im7z1djjy50d6z185k1nq8v9-ketesa-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ketesa
