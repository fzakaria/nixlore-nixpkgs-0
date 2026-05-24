From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.9.0 -> 1.9.1
Date: Sun, 24 May 2026 09:10:48 +0000
Message-ID: <523564.c4527929948@nixpkgs.nixlore.dev>
In-Reply-To: <523564@nixpkgs.nixlore.dev>
References: <523564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523564#issuecomment-4527929948
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523564`
Commit: [`609f02dc3752e5db55c214026d94f8f691045497`](https://github.com/NixOS/nixpkgs/commit/609f02dc3752e5db55c214026d94f8f691045497) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/609f02dc3752e5db55c214026d94f8f691045497..pull/523564/head))
Merge: [`e79ca0ed6d7139bde1a9f71c8a85359c426a76d0`](https://github.com/NixOS/nixpkgs/commit/e79ca0ed6d7139bde1a9f71c8a85359c426a76d0)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26355996765

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523564-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4x1vrv5phcwfd62v6ngcmr0whgra0wzr-mystmd-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523564-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s3a9kyb2xyais8lzqc2hrgcycc058g77-mystmd-1.9.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523564-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6fwbxwsmp3l0fhqa0wl9m5hldr78v1p5-mystmd-1.9.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523564-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0xbzza0mi8b6rvjj5rfxdsdz8pb5xmli-mystmd-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mystmd

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mystmd
