From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.12.2 -> 3.12.4
Date: Fri, 10 Apr 2026 01:15:47 +0000
Message-ID: <508206.c4219147561@nixpkgs.nixlore.dev>
In-Reply-To: <508206@nixpkgs.nixlore.dev>
References: <508206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508206#issuecomment-4219147561
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508206`
Commit: [`c582c8f892db79bfb83d32aad657116bf6117524`](https://github.com/NixOS/nixpkgs/commit/c582c8f892db79bfb83d32aad657116bf6117524) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c582c8f892db79bfb83d32aad657116bf6117524..pull/508206/head))
Merge: [`9e7ec9010166e92f5bcb82a342bf44aedf7f50b4`](https://github.com/NixOS/nixpkgs/commit/9e7ec9010166e92f5bcb82a342bf44aedf7f50b4)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24221302108

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508206-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ih5m5bxiafahsxcbffi76n3mdc5z0570-hmcl-3.12.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508206-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/h3zrzafhz49j3malxqf6r9dnr42ccri2-hmcl-3.12.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508206-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/jsc3pgvxai1dgjih3bi2w2lbylh635hx-hmcl-3.12.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508206-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vlz3y975vgnbxpc7nwb86b69clw05j1c-hmcl-3.12.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
