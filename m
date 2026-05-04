From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: 0.11.1 -> 0.13.0
Date: Mon, 04 May 2026 13:15:11 +0000
Message-ID: <516494.c4371338343@nixpkgs.nixlore.dev>
In-Reply-To: <516494@nixpkgs.nixlore.dev>
References: <516494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516494#issuecomment-4371338343
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516494`
Commit: [`5e6ee11b06c0221302c34bd4a024bbaf73f45fed`](https://github.com/NixOS/nixpkgs/commit/5e6ee11b06c0221302c34bd4a024bbaf73f45fed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5e6ee11b06c0221302c34bd4a024bbaf73f45fed..pull/516494/head))
Merge: [`c59f99ec85a8039d81c57d8dc13fa072e5bf0b71`](https://github.com/NixOS/nixpkgs/commit/c59f99ec85a8039d81c57d8dc13fa072e5bf0b71)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25320339313

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516494-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/712bv1k6484dkxnpfbjq4f6cif2aqhga-copacetic-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516494-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ax55xj87fsz1al3rz9snkv5df332hgjx-copacetic-0.13.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516494-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/04z6gm3mcwbb73ixxq5y6l0hz5wmry2b-copacetic-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516494-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vx8kcqw9y3nhy2yis7ml25bk75jqzqrv-copacetic-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- copacetic

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- copacetic

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copacetic

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- copacetic
