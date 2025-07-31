From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dust: 1.2.2 -> 1.2.3
Date: Thu, 31 Jul 2025 22:26:19 +0000
Message-ID: <429964.c3141529349@nixpkgs.nixlore.dev>
In-Reply-To: <429964@nixpkgs.nixlore.dev>
References: <429964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429964#issuecomment-3141529349
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429964`
Commit: [`12e1a345a4a2d97472c35dae5889ca036c58d8b9`](https://github.com/NixOS/nixpkgs/commit/12e1a345a4a2d97472c35dae5889ca036c58d8b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12e1a345a4a2d97472c35dae5889ca036c58d8b9..pull/429964/head))
Merge: [`fb798fbee5c1e8507f8d6f082678c1f36abdaa39`](https://github.com/NixOS/nixpkgs/commit/fb798fbee5c1e8507f8d6f082678c1f36abdaa39)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16661103131

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429964-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3p26zixc7rq2c3fndkrvr82rnf5kabbb-du-dust-1.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429964-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qjh6jdmvvkzdq7arxi46xmmavcqk4by1-du-dust-1.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429964-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ls52awd8h9p440iy3xj6vwlwghyjw088-du-dust-1.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dust

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dust
