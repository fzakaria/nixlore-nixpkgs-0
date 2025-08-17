From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tukai: init at 0.2.3
Date: Sun, 17 Aug 2025 22:20:56 +0000
Message-ID: <434554.c3194689388@nixpkgs.nixlore.dev>
In-Reply-To: <434554@nixpkgs.nixlore.dev>
References: <434554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434554#issuecomment-3194689388
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434554`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17026466662

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434554-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6kyszxnbs7149klsqb1nwv8bak4r5r7-tukai-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434554-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r385sayrzk1y0sziym1zviv9bgllswnp-tukai-0.2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434554-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/593csyi2qhyk7rhxygxa4qnnh7g4zah6-tukai-0.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434554-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mp03mhq6l5viziy2d883c1s366lw59wz-tukai-0.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tukai

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tukai

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tukai

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tukai
