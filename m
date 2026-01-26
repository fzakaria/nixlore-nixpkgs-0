From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 6.15.0 -> 6.16.0
Date: Mon, 26 Jan 2026 12:01:51 +0000
Message-ID: <483710.c3799222064@nixpkgs.nixlore.dev>
In-Reply-To: <483710@nixpkgs.nixlore.dev>
References: <483710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483710#issuecomment-3799222064
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483710`
Commit: [`d4e330dad0497bc00751a89a11d6992170b7e6e2`](https://github.com/NixOS/nixpkgs/commit/d4e330dad0497bc00751a89a11d6992170b7e6e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4e330dad0497bc00751a89a11d6992170b7e6e2..pull/483710/head))
Merge: [`9950e9cfe61a034d7b399dcaa8dc88911fd94e01`](https://github.com/NixOS/nixpkgs/commit/9950e9cfe61a034d7b399dcaa8dc88911fd94e01)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/21356453549

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483710-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/g4fi4h4075pnp78fvxhka0y1vjicq1n6-gitify-6.16.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483710-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/gwnzssrs3z8wpjz9iz4rp38ykbsvqn59-gitify-6.16.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483710-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/pgrfnflp0lk7cq8vm4dcijcp2vxfcb4k-gitify-6.16.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483710-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/2zcdylfyripiv798v1l20s6jmdkh7j21-gitify-6.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitify
