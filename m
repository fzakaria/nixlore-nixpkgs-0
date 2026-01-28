From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmmpr: init at 0.1.1
Date: Wed, 28 Jan 2026 20:10:35 +0000
Message-ID: <484837.c3813667695@nixpkgs.nixlore.dev>
In-Reply-To: <484837@nixpkgs.nixlore.dev>
References: <484837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484837#issuecomment-3813667695
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484837`
Commit: [`d4da45bba858d0d813246c05af6975ad969f243d`](https://github.com/NixOS/nixpkgs/commit/d4da45bba858d0d813246c05af6975ad969f243d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4da45bba858d0d813246c05af6975ad969f243d..pull/484837/head))
Merge: [`08e8ec0e2d1c7df0fce6223615c717b709890c4c`](https://github.com/NixOS/nixpkgs/commit/08e8ec0e2d1c7df0fce6223615c717b709890c4c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/21453534004

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484837-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwdsympsabiqj2x1zc2rrxkfmdlm3hwg-tmmpr-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484837-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v0dzfx5m0l04lj5dbm0m3jjlswcp7qjl-tmmpr-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484837-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgd8grdkx0dgbnv9j6n1kn5x387c1pr5-tmmpr-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484837-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3wab9yqrp72ibpgm407kv9kdba0v9440-tmmpr-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tmmpr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tmmpr

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tmmpr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tmmpr
