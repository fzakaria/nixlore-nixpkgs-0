From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircd-hybrid: 8.2.46 -> 8.2.47
Date: Mon, 20 Apr 2026 05:48:51 +0000
Message-ID: <511641.c4278181150@nixpkgs.nixlore.dev>
In-Reply-To: <511641@nixpkgs.nixlore.dev>
References: <511641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511641#issuecomment-4278181150
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511641`
Commit: [`f4de331cd3ddb646587710cb1a51c77e833a826a`](https://github.com/NixOS/nixpkgs/commit/f4de331cd3ddb646587710cb1a51c77e833a826a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4de331cd3ddb646587710cb1a51c77e833a826a..pull/511641/head))
Merge: [`e7902a8a4aa6bd2d80347887e4500e44abb513b9`](https://github.com/NixOS/nixpkgs/commit/e7902a8a4aa6bd2d80347887e4500e44abb513b9)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24650168683

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511641-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/nlf19pb9pyrq6m1c7hv4v3iscc12zsca-ircd-hybrid-8.2.47
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511641-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kdycga55p7fxhgr6caz8fs1pj9qvzqzg-ircd-hybrid-8.2.47
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511641-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3rcs0bwck9r763hiqh1az6h8zg92yp3x-ircd-hybrid-8.2.47
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511641-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7pg6d9wqhv8m4x22fcrzxnfjcqncbnbl-ircd-hybrid-8.2.47
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ircd-hybrid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ircd-hybrid

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ircd-hybrid

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ircd-hybrid
