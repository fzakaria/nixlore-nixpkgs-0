From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcb2gcode: 3.0.2 -> 3.0.4
Date: Sat, 16 May 2026 16:02:07 +0000
Message-ID: <520898.c4467354930@nixpkgs.nixlore.dev>
In-Reply-To: <520898@nixpkgs.nixlore.dev>
References: <520898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520898#issuecomment-4467354930
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520898`
Commit: [`76a286052e7bf87206b9a4872b30b40fbd33f6c3`](https://github.com/NixOS/nixpkgs/commit/76a286052e7bf87206b9a4872b30b40fbd33f6c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76a286052e7bf87206b9a4872b30b40fbd33f6c3..pull/520898/head))
Merge: [`b03a6ad1b75d6c9ebc4625489a2a2137ae634847`](https://github.com/NixOS/nixpkgs/commit/b03a6ad1b75d6c9ebc4625489a2a2137ae634847)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25966252502

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520898-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rma65jwwy21lcvlxxhdbz61gr0r3cf59-pcb2gcode-3.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520898-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g8y24jl840h0z0dzl4dvl51nwyjgv3ii-pcb2gcode-3.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520898-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c5xa644ckp53w1xahp1jajgirhrx25a6-pcb2gcode-3.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520898-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ql1frv3brb3dyq7i2ra030hw6fmwdmqr-pcb2gcode-3.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pcb2gcode

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pcb2gcode

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pcb2gcode

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pcb2gcode
