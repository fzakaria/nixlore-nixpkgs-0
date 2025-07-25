From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.07.04 -> 2025.07.24
Date: Fri, 25 Jul 2025 16:15:34 +0000
Message-ID: <428222.c3119100172@nixpkgs.nixlore.dev>
In-Reply-To: <428222@nixpkgs.nixlore.dev>
References: <428222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428222#issuecomment-3119100172
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428222`
Commit: [`430ceb64059e6f3f55206b6abfb581903b4d5ad6`](https://github.com/NixOS/nixpkgs/commit/430ceb64059e6f3f55206b6abfb581903b4d5ad6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/430ceb64059e6f3f55206b6abfb581903b4d5ad6..pull/428222/head))
Merge: [`7e22259f20c67b7fc4ddf45cb4d593808ff5924a`](https://github.com/NixOS/nixpkgs/commit/7e22259f20c67b7fc4ddf45cb4d593808ff5924a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16526242311

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428222-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3246d8i1vglwhd05p1va7rfzb7vnraj3-ytdl-sub-2025.07.24 \
  /nix/store/mlc56z6ag14iq46awp8wvkpimd9m8hlm-ytdl-sub-2025.07.24-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428222-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s92861vrdkh4fz65vb0i69njffbh2adl-ytdl-sub-2025.07.24 \
  /nix/store/gci6qslkr8sz3gc6w4vjsmqccmvm5b1h-ytdl-sub-2025.07.24-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428222-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8fzvxs21xkqim7lcqg87zr4v2b28lphf-ytdl-sub-2025.07.24 \
  /nix/store/0xn7sl1p20r42c8shzkb76f99b538hsl-ytdl-sub-2025.07.24-dist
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
