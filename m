From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwe: init at 0.3.3-a
Date: Tue, 21 Oct 2025 04:39:43 +0000
Message-ID: <454085.c3424642932@nixpkgs.nixlore.dev>
In-Reply-To: <454085@nixpkgs.nixlore.dev>
References: <454085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454085#issuecomment-3424642932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454085`
Commit: [`c542328f7b6d40705f8848c033bb04cce7ecc7fd`](https://github.com/NixOS/nixpkgs/commit/c542328f7b6d40705f8848c033bb04cce7ecc7fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c542328f7b6d40705f8848c033bb04cce7ecc7fd..pull/454085/head))
Merge: [`d9176b0b4c744647ea029cd1b62571b23e344ed0`](https://github.com/NixOS/nixpkgs/commit/d9176b0b4c744647ea029cd1b62571b23e344ed0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18672856265

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454085-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bgim0pnm689njdjnvgvmzcvwpfy2ych2-qwe-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454085-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fi9vg5hk3ljan8qg7v15aks04lrfrpna-qwe-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454085-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70dph7v5njfz1p777v41vr9dy2xvk0xj-qwe-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454085-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wqvfvbrpsh5q3v95411hs2m00m48gyh1-qwe-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qwe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qwe

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qwe

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qwe
