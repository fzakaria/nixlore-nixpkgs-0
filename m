From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.2.8 -> 6.2.10
Date: Mon, 21 Jul 2025 12:35:16 +0000
Message-ID: <427127.c3096566641@nixpkgs.nixlore.dev>
In-Reply-To: <427127@nixpkgs.nixlore.dev>
References: <427127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427127#issuecomment-3096566641
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427127`
Commit: [`4f6f5934cbbbd2ad3b298d5ec6b78d4c5c9e43e3`](https://github.com/NixOS/nixpkgs/commit/4f6f5934cbbbd2ad3b298d5ec6b78d4c5c9e43e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f6f5934cbbbd2ad3b298d5ec6b78d4c5c9e43e3..pull/427127/head))
Merge: [`c84369dc2235694af4f6117015b2afe56a90a8e8`](https://github.com/NixOS/nixpkgs/commit/c84369dc2235694af4f6117015b2afe56a90a8e8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16416859039

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427127-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rsz47cwbnrj09grpykd9r8sj4m8vz2if-chhoto-url-6.2.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427127-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p2hpv6yn2p8kd3byr8x5ryyg6xc2zhfj-chhoto-url-6.2.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427127-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h0f2k7wscffx17v87a2z0wy7y9bzmch3-chhoto-url-6.2.9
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
