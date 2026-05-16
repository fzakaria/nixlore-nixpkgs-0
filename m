From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] berglas: 2.0.12 -> 2.0.13
Date: Sat, 16 May 2026 15:54:09 +0000
Message-ID: <520985.c4467331943@nixpkgs.nixlore.dev>
In-Reply-To: <520985@nixpkgs.nixlore.dev>
References: <520985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520985#issuecomment-4467331943
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520985`
Commit: [`cf13718daf1ec721bdca19e28784cdb6f231b1dd`](https://github.com/NixOS/nixpkgs/commit/cf13718daf1ec721bdca19e28784cdb6f231b1dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf13718daf1ec721bdca19e28784cdb6f231b1dd..pull/520985/head))
Merge: [`d63a50d21c1b5c1ec23c8d09642b4d845f3fc265`](https://github.com/NixOS/nixpkgs/commit/d63a50d21c1b5c1ec23c8d09642b4d845f3fc265)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25966055346

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520985-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rln563v3h5d3sgh6dvsqdcb4qdn3sw1n-berglas-2.0.13
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520985-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/d0ainp7pw1q402r4wf66wadj8vjcyr2z-berglas-2.0.13
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520985-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hck5kznmpq0p4ha8gci7bxrvvmwh3ddf-berglas-2.0.13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520985-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qij6j14wywmczgssbgm9z5kf0671c560-berglas-2.0.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- berglas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- berglas

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- berglas

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- berglas
