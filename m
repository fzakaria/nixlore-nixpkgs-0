From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.10.3 -> 3.11.1
Date: Fri, 20 Feb 2026 12:20:00 +0000
Message-ID: <491032.c3933865727@nixpkgs.nixlore.dev>
In-Reply-To: <491032@nixpkgs.nixlore.dev>
References: <491032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491032#issuecomment-3933865727
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491032`
Commit: [`7749abf7ba8b8c611312a44099001402981e0cb1`](https://github.com/NixOS/nixpkgs/commit/7749abf7ba8b8c611312a44099001402981e0cb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7749abf7ba8b8c611312a44099001402981e0cb1..pull/491032/head))
Merge: [`fd75cffebb1f66a2b043264f9bae0253916298db`](https://github.com/NixOS/nixpkgs/commit/fd75cffebb1f66a2b043264f9bae0253916298db)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/22223347590

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491032-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/142idx4dlk1bijx4v5v9j72s1gkrd5qa-hmcl-3.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491032-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/29z518rkh90iwfh6jzks830z6pnqvq57-hmcl-3.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491032-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/a08f1nzz4faj51kcy57kx5pgs9s62x4y-hmcl-3.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491032-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/66b1jzn371w24csx1rilf354n3zp8flr-hmcl-3.11.1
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
