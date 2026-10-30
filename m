From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highscore-prosystem: 0-unstable-2026-05-16 -> 0-unstable-2026-06-27
Date: Fri, 30 Oct 2026 16:52:33 +0000
Message-ID: <533349.c6528344483@nixpkgs.nixlore.dev>
In-Reply-To: <533349@nixpkgs.nixlore.dev>
References: <533349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533349#issuecomment-6528344483
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 533349 --eval local`
Commit: [`51db84f554027ce9a8aa2752c90d2400a23e4bcc`](https://github.com/NixOS/nixpkgs/commit/51db84f554027ce9a8aa2752c90d2400a23e4bcc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51db84f554027ce9a8aa2752c90d2400a23e4bcc..pull/533349/head))
Merge: [`3edc2fc3a88f8cd3f2ddae89115676918e718b65`](https://github.com/NixOS/nixpkgs/commit/3edc2fc3a88f8cd3f2ddae89115676918e718b65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41092461754/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bjc17lkq1mamhki2g6zm7vkfbhfl9nws-highscore-0-unstable-2026-02-01 \
  /nix/store/1f7k20bhbsdjxa99vqmhjh82jsi2mi36-highscore-prosystem-0-unstable-2026-06-27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pr9s1azrzxfxnb6wm21r5kr7dl6n7c9l-highscore-prosystem-0-unstable-2026-06-27 \
  /nix/store/1f7lxccp8jam3gih7m6m2m31qk44wpxb-highscore-0-unstable-2026-02-01
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- highscore-prosystem
- highscore

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- highscore-prosystem
- highscore
