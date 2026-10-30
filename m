From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highscore-nestopia: 0-unstable-2026-05-31 -> 0-unstable-2026-06-27
Date: Fri, 30 Oct 2026 17:00:22 +0000
Message-ID: <533348.c6528506540@nixpkgs.nixlore.dev>
In-Reply-To: <533348@nixpkgs.nixlore.dev>
References: <533348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533348#issuecomment-6528506540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 533348 --eval local`
Commit: [`5cc2a74ccd522794f2f99e5a754ac8cb506fe0f3`](https://github.com/NixOS/nixpkgs/commit/5cc2a74ccd522794f2f99e5a754ac8cb506fe0f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cc2a74ccd522794f2f99e5a754ac8cb506fe0f3..pull/533348/head))
Merge: [`05f5bbe4a70407d1b34dadeb6fd64088cd091b09`](https://github.com/NixOS/nixpkgs/commit/05f5bbe4a70407d1b34dadeb6fd64088cd091b09)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41093514666/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vz6c61a2w7wy2y1349nn6v0234dqg8fj-highscore-0-unstable-2026-02-01 \
  /nix/store/baz128wls7m2vwdmqxiyj8w94c5z3b9z-highscore-nestopia-0-unstable-2026-06-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dah6i05ziifcaa6bh3yrpgpck6fx54fm-highscore-nestopia-0-unstable-2026-06-27 \
  /nix/store/pgkqhmkv0asqgz8i8x0akr162m1sbv1g-highscore-0-unstable-2026-02-01
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- highscore-nestopia
- highscore

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- highscore-nestopia
- highscore
