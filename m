From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.13.2 -> 3.14.1
Date: Thu, 21 May 2026 01:57:02 +0000
Message-ID: <522449.c4504093369@nixpkgs.nixlore.dev>
In-Reply-To: <522449@nixpkgs.nixlore.dev>
References: <522449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522449#issuecomment-4504093369
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522449`
Commit: [`5bfd15a4a6bd8bce4acf4b8ff78b29811ff3ceaa`](https://github.com/NixOS/nixpkgs/commit/5bfd15a4a6bd8bce4acf4b8ff78b29811ff3ceaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5bfd15a4a6bd8bce4acf4b8ff78b29811ff3ceaa..pull/522449/head))
Merge: [`dbcebfabb03184324d60b4812eaad9114840ee76`](https://github.com/NixOS/nixpkgs/commit/dbcebfabb03184324d60b4812eaad9114840ee76)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/26200692816

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522449-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/6b9rq6bgr48r3lfqdn2q8r7layabc2xg-hmcl-3.14.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522449-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ln7ximx81qkn6svcf3xhfjm0baf5a52p-hmcl-3.14.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522449-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1m2wjg9i38z5sg18k3a50i627zmjfdnm-hmcl-3.14.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522449-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1hs1abkg2zig0zgmpdyxc5jfp96n24f6-hmcl-3.14.1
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
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- hmcl
