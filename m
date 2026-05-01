From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazytrivy: 1.2.0 -> 1.3.3
Date: Fri, 01 May 2026 06:35:00 +0000
Message-ID: <515307.c4358170598@nixpkgs.nixlore.dev>
In-Reply-To: <515307@nixpkgs.nixlore.dev>
References: <515307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515307#issuecomment-4358170598
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515307`
Commit: [`f096459f72b61e9d81e7155b2267184af233b21c`](https://github.com/NixOS/nixpkgs/commit/f096459f72b61e9d81e7155b2267184af233b21c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f096459f72b61e9d81e7155b2267184af233b21c..pull/515307/head))
Merge: [`b7ac74f12f10bf478377f5367db90ef8ae8b3d70`](https://github.com/NixOS/nixpkgs/commit/b7ac74f12f10bf478377f5367db90ef8ae8b3d70)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25204664479

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515307-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/zngn0pnkn2rph97j8clmkrh53756cig8-lazytrivy-1.3.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515307-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/i5vblc1q6z53hrq4rx2jxma1swrh52bl-lazytrivy-1.3.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515307-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8p1xx6cplllfkhyy3fd38mzp8dpww7ir-lazytrivy-1.3.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515307-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pla4x0a74w98gwyvsh1fmhlb75zqi62p-lazytrivy-1.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lazytrivy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lazytrivy

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lazytrivy

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lazytrivy
