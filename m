From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.10.16 -> 2025.10.23
Date: Tue, 28 Oct 2025 20:34:34 +0000
Message-ID: <456540.c3458374579@nixpkgs.nixlore.dev>
In-Reply-To: <456540@nixpkgs.nixlore.dev>
References: <456540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456540#issuecomment-3458374579
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456540`
Commit: [`cca4a0765aa3b46e2333b78589b020a16bf297bb`](https://github.com/NixOS/nixpkgs/commit/cca4a0765aa3b46e2333b78589b020a16bf297bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cca4a0765aa3b46e2333b78589b020a16bf297bb..pull/456540/head))
Merge: [`aac8ff493a7697a8c74d8b47aeaf38cc8ee4e6c8`](https://github.com/NixOS/nixpkgs/commit/aac8ff493a7697a8c74d8b47aeaf38cc8ee4e6c8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18887891212

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456540-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1bldb2d69n2x2v58kbslq4gjjwkg1q2c-ytdl-sub-2025.10.23 \
  /nix/store/bd9xnrm85h4fkw8hwsl6kdl9c68dxi4z-ytdl-sub-2025.10.23-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456540-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fi8xpg6y3b1551892xpsx8aj5rqnlj9l-ytdl-sub-2025.10.23 \
  /nix/store/hqd1f0a0x6008516bbjf9g6r73gngkbn-ytdl-sub-2025.10.23-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456540-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2xk033nmfjzdhdgflzpbinr6g6k7vq3v-ytdl-sub-2025.10.23 \
  /nix/store/fvs049ga1dwyf20q88cy5fmdq2myvah2-ytdl-sub-2025.10.23-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456540-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zw98bsc941jwb1wmrmzdrj9nasyna3zx-ytdl-sub-2025.10.23 \
  /nix/store/hhf777sjzfdsv39lw98izila68wz075g-ytdl-sub-2025.10.23-dist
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
