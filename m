From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: 0.1-unstable-2026-08-21 -> 0.1-unstable-2026-10-22
Date: Fri, 30 Oct 2026 06:05:51 +0000
Message-ID: <580008.c6516200078@nixpkgs.nixlore.dev>
In-Reply-To: <580008@nixpkgs.nixlore.dev>
References: <580008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580008#issuecomment-6516200078
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580008`
Commit: [`a47bc3d933402ba3159a1f09e8509cac1dda4eae`](https://github.com/NixOS/nixpkgs/commit/a47bc3d933402ba3159a1f09e8509cac1dda4eae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a47bc3d933402ba3159a1f09e8509cac1dda4eae..pull/580008/head))
Merge: [`1a7dc234ec479edc129d200568f85c4c3f5ca62e`](https://github.com/NixOS/nixpkgs/commit/1a7dc234ec479edc129d200568f85c4c3f5ca62e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010010205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0h94fqvlsz8qiiggx31ak5n26b2gj88i-grimblast-0.1-unstable-2026-10-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iwq8qppf8n3c385klxa3n87xxhfkjjsy-grimblast-0.1-unstable-2026-10-22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grimblast

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grimblast
