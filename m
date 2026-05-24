From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.9.0 -> 1.9.1
Date: Sun, 24 May 2026 08:04:23 +0000
Message-ID: <523547.c4527791079@nixpkgs.nixlore.dev>
In-Reply-To: <523547@nixpkgs.nixlore.dev>
References: <523547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523547#issuecomment-4527791079
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523547`
Commit: [`394ba29a51c0a3bdfda00738f1d73ea8e1fbcff9`](https://github.com/NixOS/nixpkgs/commit/394ba29a51c0a3bdfda00738f1d73ea8e1fbcff9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/394ba29a51c0a3bdfda00738f1d73ea8e1fbcff9..pull/523547/head))
Merge: [`87a07894d0c37366a8d1b7f716e3a32e6ad1bc98`](https://github.com/NixOS/nixpkgs/commit/87a07894d0c37366a8d1b7f716e3a32e6ad1bc98)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26354292573

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523547-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w8bn6361cxnsqci21hc9f1dfqz28zk4v-mystmd-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523547-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bn8x61chyz6njxz79mcdw0wy3jm5ydpa-mystmd-1.9.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523547-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8dw3dx09wrf9wrzsrqa29vxdgclb6qx0-mystmd-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523547-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/a6kl9qcli5zaz0fvsw8nxkcwqj4b4jws-mystmd-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd
