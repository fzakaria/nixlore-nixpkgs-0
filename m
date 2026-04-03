From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 0.11.4-etke54 -> 1.1.0
Date: Fri, 03 Apr 2026 12:33:58 +0000
Message-ID: <506270.c4183299814@nixpkgs.nixlore.dev>
In-Reply-To: <506270@nixpkgs.nixlore.dev>
References: <506270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506270#issuecomment-4183299814
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506270`
Commit: [`e33b07cdf4c480bb986febdbc94c882d30482c5b`](https://github.com/NixOS/nixpkgs/commit/e33b07cdf4c480bb986febdbc94c882d30482c5b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e33b07cdf4c480bb986febdbc94c882d30482c5b..pull/506270/head))
Merge: [`6898d6a7b89aad417df2c282fd0c6db9953f49c8`](https://github.com/NixOS/nixpkgs/commit/6898d6a7b89aad417df2c282fd0c6db9953f49c8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23946145898

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506270-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5q3gnbxv6m319bc233rcaad4anrj7siz-ketesa-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506270-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kag1map5nz9dixhqj94wq39cmzx25n8x-ketesa-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506270-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4bdkq2gw35b0q92q2i39p63h695ji061-ketesa-1.0.0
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
