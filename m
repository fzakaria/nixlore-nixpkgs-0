From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.11.0 -> 3.12.0
Date: Sat, 13 Dec 2025 16:45:52 +0000
Message-ID: <470388.c3649611663@nixpkgs.nixlore.dev>
In-Reply-To: <470388@nixpkgs.nixlore.dev>
References: <470388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470388#issuecomment-3649611663
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470388`
Commit: [`d290cd0e8313fdd07541b508490d5eb61834b89d`](https://github.com/NixOS/nixpkgs/commit/d290cd0e8313fdd07541b508490d5eb61834b89d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d290cd0e8313fdd07541b508490d5eb61834b89d..pull/470388/head))
Merge: [`5376cfd9fa83ba34c2aeffd3dea9c0ad7d4b0dbd`](https://github.com/NixOS/nixpkgs/commit/5376cfd9fa83ba34c2aeffd3dea9c0ad7d4b0dbd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20194831700

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470388-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kp1xprbzaf1y83baaxrg9fyhap3mpzq6-smtp4dev-3.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470388-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ypsnmmrdw99g8g8vn07pn8mvxlabdmr4-smtp4dev-3.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470388-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1szl6792v8n23hlfgy84kjw74riax5z1-smtp4dev-3.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
