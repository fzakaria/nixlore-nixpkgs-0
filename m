From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.10.3 -> 3.11.0
Date: Sat, 06 Dec 2025 18:15:19 +0000
Message-ID: <468474.c3620854586@nixpkgs.nixlore.dev>
In-Reply-To: <468474@nixpkgs.nixlore.dev>
References: <468474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468474#issuecomment-3620854586
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468474`
Commit: [`a7df525a9950e8312d014c21724c470724842180`](https://github.com/NixOS/nixpkgs/commit/a7df525a9950e8312d014c21724c470724842180) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7df525a9950e8312d014c21724c470724842180..pull/468474/head))
Merge: [`3acb9c322a03b04b1861287227d1db1a13c6ae68`](https://github.com/NixOS/nixpkgs/commit/3acb9c322a03b04b1861287227d1db1a13c6ae68)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19992311284

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468474-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0k37fva4af7ly0j7w2vwpjy4xr1byibl-smtp4dev-3.11.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468474-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hphm48i1xw2k3s18a996pcfjcz2nif9x-smtp4dev-3.11.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468474-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4k9a133ik892118din9xhmka6bwvbv8w-smtp4dev-3.11.0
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
