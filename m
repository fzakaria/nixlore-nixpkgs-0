From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.12.4 -> 3.13.2
Date: Sun, 26 Apr 2026 00:11:50 +0000
Message-ID: <513425.c4320865070@nixpkgs.nixlore.dev>
In-Reply-To: <513425@nixpkgs.nixlore.dev>
References: <513425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513425#issuecomment-4320865070
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513425`
Commit: [`45619258ea4ae703108d4a8f120d3fee85e93fa2`](https://github.com/NixOS/nixpkgs/commit/45619258ea4ae703108d4a8f120d3fee85e93fa2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45619258ea4ae703108d4a8f120d3fee85e93fa2..pull/513425/head))
Merge: [`4ec0c3f8a206f6f6baa13aef0149feb5e530ecad`](https://github.com/NixOS/nixpkgs/commit/4ec0c3f8a206f6f6baa13aef0149feb5e530ecad)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24943867406

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513425-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/d515phfspl50g1kvk2jh4ylqa4y9x4nk-hmcl-3.13.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513425-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hja3c4bam159yl732fs2bbyailb8rq7s-hmcl-3.13.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513425-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vfq6ss2plcaclfjnvh5jj76gld4hkgcl-hmcl-3.13.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513425-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/y9mm5wyb7wi8i94aakslj46lsj44cqwn-hmcl-3.13.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
