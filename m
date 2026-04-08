From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-qs: 0.0.10 -> 0.0.12
Date: Wed, 08 Apr 2026 10:43:58 +0000
Message-ID: <505125.c4205668940@nixpkgs.nixlore.dev>
In-Reply-To: <505125@nixpkgs.nixlore.dev>
References: <505125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505125#issuecomment-4205668940
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505125`
Commit: [`3e8e73b859a05ad8253a6ec48c06e1fa7da63782`](https://github.com/NixOS/nixpkgs/commit/3e8e73b859a05ad8253a6ec48c06e1fa7da63782) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e8e73b859a05ad8253a6ec48c06e1fa7da63782..pull/505125/head))
Merge: [`89816229c07249e2d2ab730f619f9a413862d673`](https://github.com/NixOS/nixpkgs/commit/89816229c07249e2d2ab730f619f9a413862d673)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24130948410

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505125-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/hz0i3968xd6c9clv1nq3a6xv7id2s3rq-noctalia-qs-0.0.12 \
  /nix/store/aycd5880irpw33w7b32mgfm0y1vwl6yl-noctalia-shell-4.7.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-505125-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1gr1sjpyydp7w5ilf1k7shq9c9drjdyf-noctalia-qs-0.0.12 \
  /nix/store/s1fda4ldi8jf8bsxsnx117fn3gkya9zx-noctalia-shell-4.7.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- noctalia-qs
- noctalia-shell

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- noctalia-qs
- noctalia-shell
