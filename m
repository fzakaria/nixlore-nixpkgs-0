From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastdds: 3.6.2 -> 3.6.3
Date: Thu, 26 Nov 2026 01:44:48 +0000
Message-ID: <593002.c7180082949@nixpkgs.nixlore.dev>
In-Reply-To: <593002@nixpkgs.nixlore.dev>
References: <593002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593002#issuecomment-7180082949
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593002`
Commit: [`f2cd3414d1f9fc621e3ad1cb6b972161c2fdd101`](https://github.com/NixOS/nixpkgs/commit/f2cd3414d1f9fc621e3ad1cb6b972161c2fdd101) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2cd3414d1f9fc621e3ad1cb6b972161c2fdd101..pull/593002/head))
Merge: [`84c350b941f57db1a6f0f658bc10ba60661726d4`](https://github.com/NixOS/nixpkgs/commit/84c350b941f57db1a6f0f658bc10ba60661726d4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737108396/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwg041v3rcyd2y70sfdfkyw5f6729413-fastdds-3.6.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fastdds
