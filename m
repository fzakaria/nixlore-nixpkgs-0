From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quake3e: 2025-10-14 -> 2026-10-14
Date: Tue, 20 Oct 2026 09:19:23 +0000
Message-ID: <573945.c6287697485@nixpkgs.nixlore.dev>
In-Reply-To: <573945@nixpkgs.nixlore.dev>
References: <573945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573945#issuecomment-6287697485
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573945`
Commit: [`b627664dde6f000036e10cf3bf33fca8d076272c`](https://github.com/NixOS/nixpkgs/commit/b627664dde6f000036e10cf3bf33fca8d076272c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b627664dde6f000036e10cf3bf33fca8d076272c..pull/573945/head))
Merge: [`728e2b7712a30b80b17aa7b358670f42602431e9`](https://github.com/NixOS/nixpkgs/commit/728e2b7712a30b80b17aa7b358670f42602431e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39398990394/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/caj2xh5mm5g1xwqca1qs1xgh2dg139mb-Quake3e-2026-10-14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfxnnszh81gfdrxl2npbskb9bllh00vi-Quake3e-2026-10-14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- quake3e

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- quake3e

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
