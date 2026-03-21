From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linum: init at 1.0.7
Date: Sat, 21 Mar 2026 07:33:07 +0000
Message-ID: <501867.c4102769291@nixpkgs.nixlore.dev>
In-Reply-To: <501867@nixpkgs.nixlore.dev>
References: <501867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501867#issuecomment-4102769291
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501867`
Commit: [`e28c9b24bca9f994211b89a2751b7cd3ad00f0a0`](https://github.com/NixOS/nixpkgs/commit/e28c9b24bca9f994211b89a2751b7cd3ad00f0a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e28c9b24bca9f994211b89a2751b7cd3ad00f0a0..pull/501867/head))
Merge: [`4bba88058704b874a48773cb827f1035cab4fb58`](https://github.com/NixOS/nixpkgs/commit/4bba88058704b874a48773cb827f1035cab4fb58)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23374791793

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501867-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rd52a0gxr63dr8vkmk0xb2p81pfvjssn-linum-1.0.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501867-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jzagqyn9p4yifzdavn3nxqnjankkwfqc-linum-1.0.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501867-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/43rlv3hazwg9qsi3y3nscj1zgs2zfvjb-linum-1.0.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501867-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zwhb9ggnyj9j2x0vwawb85kvrk7d95bs-linum-1.0.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- linum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- linum

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- linum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- linum
