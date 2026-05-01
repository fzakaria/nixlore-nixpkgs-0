From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joularjx: 2.9.0 -> 3.1.0
Date: Fri, 01 May 2026 08:43:52 +0000
Message-ID: <515340.c4358551759@nixpkgs.nixlore.dev>
In-Reply-To: <515340@nixpkgs.nixlore.dev>
References: <515340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515340#issuecomment-4358551759
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515340`
Commit: [`c3d0f465885c1298a2a4e6ee8e90928557856f25`](https://github.com/NixOS/nixpkgs/commit/c3d0f465885c1298a2a4e6ee8e90928557856f25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3d0f465885c1298a2a4e6ee8e90928557856f25..pull/515340/head))
Merge: [`5cadcdf1ade597443ed3642ff0824472da2e4974`](https://github.com/NixOS/nixpkgs/commit/5cadcdf1ade597443ed3642ff0824472da2e4974)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25208351007

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515340-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/1p7lb4wi0a4ra4wlajhclq3s0bfghjjh-joularjx-3.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515340-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bcfy3j5k87flhhh5fdxq4482gznp5dvh-joularjx-3.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- joularjx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- joularjx

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
