From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] berglas: 2.0.11 -> 2.0.12
Date: Sun, 26 Apr 2026 08:19:25 +0000
Message-ID: <513624.c4321609629@nixpkgs.nixlore.dev>
In-Reply-To: <513624@nixpkgs.nixlore.dev>
References: <513624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513624#issuecomment-4321609629
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513624`
Commit: [`fe380d300f7d02ee900590238d63d3d442c3563e`](https://github.com/NixOS/nixpkgs/commit/fe380d300f7d02ee900590238d63d3d442c3563e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe380d300f7d02ee900590238d63d3d442c3563e..pull/513624/head))
Merge: [`2110c94669c72c709c4208a3e081a9f2a8d8e438`](https://github.com/NixOS/nixpkgs/commit/2110c94669c72c709c4208a3e081a9f2a8d8e438)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24951904682

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513624-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3xnr403s257glz27wpab4xviqy19a5fm-berglas-2.0.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513624-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/34g08ixm372vgh0n1nxi6p9iwzs83smv-berglas-2.0.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513624-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cv9vhjy38kbckjjmgg5vxl3r62lmcwx4-berglas-2.0.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513624-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vjq718j188lb6hm6vwyy9y3vzddgm42v-berglas-2.0.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- berglas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- berglas

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- berglas

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- berglas
