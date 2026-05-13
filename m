From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-agave: 2.3.12 -> 3.1.14
Date: Wed, 13 May 2026 08:44:20 +0000
Message-ID: <519673.c4439037188@nixpkgs.nixlore.dev>
In-Reply-To: <519673@nixpkgs.nixlore.dev>
References: <519673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519673#issuecomment-4439037188
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519673`
Commit: [`e977216902234c4c6128d5b036fe43928aef82d2`](https://github.com/NixOS/nixpkgs/commit/e977216902234c4c6128d5b036fe43928aef82d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e977216902234c4c6128d5b036fe43928aef82d2..pull/519673/head))
Merge: [`380f2ca94627096fc7ccf0461a67aec053659087`](https://github.com/NixOS/nixpkgs/commit/380f2ca94627096fc7ccf0461a67aec053659087)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25784623096

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519673-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0r1ljry30qzxmvygnr8dx4i6syh9ilhq-solana-agave-3.1.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519673-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qgsgc8n2vbjzdnqb85299z8k6zqc6190-solana-agave-3.1.14
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519673-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ljy1yfhkn9yg6jbn56xxnh4cax4x4i28-solana-agave-3.1.14
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519673-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/54inda9qhzv6yqisdvi8lwjyr8zjggvz-solana-agave-3.1.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- solana-agave

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- solana-agave

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- solana-agave

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- solana-agave
