From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dontgo403: 1.0.2 -> 2.0.1
Date: Sun, 24 May 2026 18:40:51 +0000
Message-ID: <523709.c4529640369@nixpkgs.nixlore.dev>
In-Reply-To: <523709@nixpkgs.nixlore.dev>
References: <523709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523709#issuecomment-4529640369
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523709`
Commit: [`f6f091de9d701e9d4f88085c67b7dc16f39654a1`](https://github.com/NixOS/nixpkgs/commit/f6f091de9d701e9d4f88085c67b7dc16f39654a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6f091de9d701e9d4f88085c67b7dc16f39654a1..pull/523709/head))
Merge: [`92bbe63943bca0f9c2e2be88c2d3c73670686f93`](https://github.com/NixOS/nixpkgs/commit/92bbe63943bca0f9c2e2be88c2d3c73670686f93)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26369440110

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523709-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/pwa655s77m4571m4rnyfhpzfcw3ramxs-dontgo403-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523709-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dcnyind9fp7cnj85p3055mhdsa6jvcr7-dontgo403-2.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523709-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/flhx6h7hq68dz918av38454jivr1f3r3-dontgo403-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523709-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2545cxaxydpcwpgpafhq7rdb8xmx6053-dontgo403-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dontgo403

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dontgo403

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dontgo403

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dontgo403
