From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netmask: 2.4.4 -> 2.5.0
Date: Thu, 07 May 2026 14:23:31 +0000
Message-ID: <517697.c4397963934@nixpkgs.nixlore.dev>
In-Reply-To: <517697@nixpkgs.nixlore.dev>
References: <517697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517697#issuecomment-4397963934
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517697`
Commit: [`aaba346b893c1db69c260e3d2f168aa22185fa23`](https://github.com/NixOS/nixpkgs/commit/aaba346b893c1db69c260e3d2f168aa22185fa23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aaba346b893c1db69c260e3d2f168aa22185fa23..pull/517697/head))
Merge: [`94d44aeedc3e484ac10590c5add4dd451fec9013`](https://github.com/NixOS/nixpkgs/commit/94d44aeedc3e484ac10590c5add4dd451fec9013)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25501335399

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517697-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zaj7yirqcy9hp8ikd6madp9lr4a4m67q-netmask-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517697-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/anl4qykd6f42jynlng34812i1fnfy9lw-netmask-2.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517697-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8wvi9acdp24zs42lzr7n7rfnhdmks61p-netmask-2.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517697-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gyff6dcmizc03kxcva5a8lnv5n7sblc1-netmask-2.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netmask

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netmask

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netmask

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- netmask
