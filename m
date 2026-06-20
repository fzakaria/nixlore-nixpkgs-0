From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunbun: 1.5.0 -> 1.6.1
Date: Sat, 20 Jun 2026 21:12:58 +0000
Message-ID: <533737.c4760002923@nixpkgs.nixlore.dev>
In-Reply-To: <533737@nixpkgs.nixlore.dev>
References: <533737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533737#issuecomment-4760002923
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533737`
Commit: [`4d8419c51be5a5f4360c26a7e3c16a26d33149a3`](https://github.com/NixOS/nixpkgs/commit/4d8419c51be5a5f4360c26a7e3c16a26d33149a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d8419c51be5a5f4360c26a7e3c16a26d33149a3..pull/533737/head))
Merge: [`c7a5f687b168cc9e096908a5c15bad5e0d1fcfad`](https://github.com/NixOS/nixpkgs/commit/c7a5f687b168cc9e096908a5c15bad5e0d1fcfad)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27883874439

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533737-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ir9kn73xspza706f6xbb664nifq9424s-bunbun-1.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-533737-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2gx24knw7zp157n2amv8gg6my4xnl4sq-bunbun-1.6.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533737-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3kjban6rih94xghrh2n19w5sy00c2002-bunbun-1.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-533737-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rmb75pzzrg3w20hr6cnw31myck6n1074-bunbun-1.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bunbun

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bunbun

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bunbun

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- bunbun
