From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.08.15.post2 -> 2025.09.09
Date: Wed, 10 Sep 2025 11:23:34 +0000
Message-ID: <441726.c3274520194@nixpkgs.nixlore.dev>
In-Reply-To: <441726@nixpkgs.nixlore.dev>
References: <441726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441726#issuecomment-3274520194
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441726`
Commit: [`d043a3f80f32dc0d3e47231d2d9423c8520a0eca`](https://github.com/NixOS/nixpkgs/commit/d043a3f80f32dc0d3e47231d2d9423c8520a0eca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d043a3f80f32dc0d3e47231d2d9423c8520a0eca..pull/441726/head))
Merge: [`5667209d58d1e9d7d0100f00e6e9f9fbfd4a6428`](https://github.com/NixOS/nixpkgs/commit/5667209d58d1e9d7d0100f00e6e9f9fbfd4a6428)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17611701282

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441726-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c5qmkskzn4x0bxchf91vjsvfg7i9ffad-ytdl-sub-2025.09.09 \
  /nix/store/rmqlczr3lvk521mm42s8xma2wz5gj8pc-ytdl-sub-2025.09.09-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-441726-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rryr9agasyycqbi8a3ra2gxvvxg4dfyn-ytdl-sub-2025.09.09 \
  /nix/store/n24ck7c23mqnph4qy3rfn6b836ags35m-ytdl-sub-2025.09.09-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-441726-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qqmlgn3vq8qw8cxy89mvkan6svdd8fa1-ytdl-sub-2025.09.09 \
  /nix/store/vzx8cd3x2n6v0s4ag9lpcvk9masqv4np-ytdl-sub-2025.09.09-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-441726-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4x0klgygpwrcq61zxg78j6c9sdqlzf82-ytdl-sub-2025.09.09 \
  /nix/store/cdzvxrs6cfzwnlypjfc4v40bzssyg23g-ytdl-sub-2025.09.09-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ytdl-sub
- ytdl-sub.dist
