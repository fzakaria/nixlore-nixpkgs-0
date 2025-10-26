From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: 0.11.1-etke48 -> 0.11.1-etke49
Date: Sun, 26 Oct 2025 18:18:43 +0000
Message-ID: <455910.c3448747525@nixpkgs.nixlore.dev>
In-Reply-To: <455910@nixpkgs.nixlore.dev>
References: <455910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455910#issuecomment-3448747525
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455910`
Commit: [`6c6bc149ddd9dab65657873ab33dc37c2b420b64`](https://github.com/NixOS/nixpkgs/commit/6c6bc149ddd9dab65657873ab33dc37c2b420b64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c6bc149ddd9dab65657873ab33dc37c2b420b64..pull/455910/head))
Merge: [`3a594c0cd41d09439f16c97993d18006357fd781`](https://github.com/NixOS/nixpkgs/commit/3a594c0cd41d09439f16c97993d18006357fd781)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18821757233

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455910-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rl8081jhh17401gsfmczwi40hyxrl76q-synapse-admin-etkecc-0.11.1-etke49
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455910-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k3s6fy33x5vp2w2wh3i84h8q57jin3yz-synapse-admin-etkecc-0.11.1-etke49
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455910-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4x793xwya365rkl6jv3w2jwpprqbki3m-synapse-admin-etkecc-0.11.1-etke49
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455910-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/riv6xy8g5am17cry73pydmkbqy907nny-synapse-admin-etkecc-0.11.1-etke49
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
