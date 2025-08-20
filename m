From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytdl-sub: 2025.07.24 -> 2025.08.15.post2
Date: Wed, 20 Aug 2025 10:45:35 +0000
Message-ID: <435135.c3205540194@nixpkgs.nixlore.dev>
In-Reply-To: <435135@nixpkgs.nixlore.dev>
References: <435135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435135#issuecomment-3205540194
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435135`
Commit: [`af6ad787396532e55fc98bbb43917ccffbf71592`](https://github.com/NixOS/nixpkgs/commit/af6ad787396532e55fc98bbb43917ccffbf71592) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af6ad787396532e55fc98bbb43917ccffbf71592..pull/435135/head))
Merge: [`f10c0b684ffc02f90d21840d0adaff9cbf0c2906`](https://github.com/NixOS/nixpkgs/commit/f10c0b684ffc02f90d21840d0adaff9cbf0c2906)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17095663752

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435135-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kgf5d5sn2fb2kvdvhac0vjf3d3b5qyax-ytdl-sub-2025.08.15.post2 \
  /nix/store/fyaca4n0jsw3kv4jnmwkk6vi8darar31-ytdl-sub-2025.08.15.post2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435135-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j42dyn4njp43x8v0wbbf37ai9977lz2h-ytdl-sub-2025.08.15.post2 \
  /nix/store/nyzwsg2xknvnkgis27lzhzy3aq8as6jk-ytdl-sub-2025.08.15.post2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435135-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ldp547rgp2l8fs20blczdzpa069m2160-ytdl-sub-2025.08.15.post2 \
  /nix/store/hcmvhmngv0ch0hy73jpvcbc5lfmvcxzj-ytdl-sub-2025.08.15.post2-dist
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
