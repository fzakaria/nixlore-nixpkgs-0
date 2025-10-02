From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.09.13 -> 2025.09.27.post4
Date: Thu, 02 Oct 2025 12:08:50 +0000
Message-ID: <447974.c3360888424@nixpkgs.nixlore.dev>
In-Reply-To: <447974@nixpkgs.nixlore.dev>
References: <447974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447974#issuecomment-3360888424
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447974`
Commit: [`7fa9199d896609578e46a20b9bcf441ae7d68cd2`](https://github.com/NixOS/nixpkgs/commit/7fa9199d896609578e46a20b9bcf441ae7d68cd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fa9199d896609578e46a20b9bcf441ae7d68cd2..pull/447974/head))
Merge: [`94e802a408c5a64503c6221a2d54b3d54eb37809`](https://github.com/NixOS/nixpkgs/commit/94e802a408c5a64503c6221a2d54b3d54eb37809)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18192085060

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447974-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/966qsv0s1nvr4fkjzxrww9is3mzw02d3-ytdl-sub-2025.09.27.post4 \
  /nix/store/vn00y1rl1ng7pqzjhhx561jaa6jbswsx-ytdl-sub-2025.09.27.post4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447974-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rhjib9xnyx2c9ijh1hqqy55rmz3wq8ik-ytdl-sub-2025.09.27.post4 \
  /nix/store/ar0wfklk5yknyw6srl7wxhs838p45rdj-ytdl-sub-2025.09.27.post4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447974-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5lb5yyr39qc85s8p0as5k3kkcl1bcf9l-ytdl-sub-2025.09.27.post4 \
  /nix/store/2x5wj6jjmshln1x41gzg7pwq7g03c2m8-ytdl-sub-2025.09.27.post4-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447974-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dai1xja7w1ixw7bqabrqamm7ah3xv013-ytdl-sub-2025.09.27.post4 \
  /nix/store/0zj5nd95wlgvyhxcwc2v94g9mvidkhf8-ytdl-sub-2025.09.27.post4-dist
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
