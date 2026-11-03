From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-desktop: 2.0.0-unstable-2026-08-31 -> 2.1.0-pre1-unstable-2026-11-07
Date: Tue, 03 Nov 2026 11:43:24 +0000
Message-ID: <580900.c6602900030@nixpkgs.nixlore.dev>
In-Reply-To: <580900@nixpkgs.nixlore.dev>
References: <580900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580900#issuecomment-6602900030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580900`
Commit: [`9ed0f7088ead27699fc2796fc380854a7b09bd7c`](https://github.com/NixOS/nixpkgs/commit/9ed0f7088ead27699fc2796fc380854a7b09bd7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ed0f7088ead27699fc2796fc380854a7b09bd7c..pull/580900/head))
Merge: [`892ff585987876c10ae4e61990bdbf253d8c3631`](https://github.com/NixOS/nixpkgs/commit/892ff585987876c10ae4e61990bdbf253d8c3631)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41628304703/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dbyinv9h4cj8kp2mkvaggvxsas0x56j0-jellyfin-desktop-2.0.0-unstable-2026-10-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v2jbzjlfy459ql0hbcz0306s2ik1pnz3-jellyfin-desktop-2.0.0-unstable-2026-10-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dcjgigrbh814yj7vc2awk3x788kcf14-jellyfin-desktop-2.0.0-unstable-2026-10-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jellyfin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jellyfin-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jellyfin-desktop
