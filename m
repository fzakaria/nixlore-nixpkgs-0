From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-displays: 2.0.1 -> 2.0.2
Date: Fri, 27 Nov 2026 10:24:23 +0000
Message-ID: <593953.c7215846545@nixpkgs.nixlore.dev>
In-Reply-To: <593953@nixpkgs.nixlore.dev>
References: <593953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593953#issuecomment-7215846545
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593953`
Commit: [`5f5cfc627a9a4e3473ce32ce7e75f18081efb247`](https://github.com/NixOS/nixpkgs/commit/5f5cfc627a9a4e3473ce32ce7e75f18081efb247) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5f5cfc627a9a4e3473ce32ce7e75f18081efb247..pull/593953/head))
Merge: [`fb9ada5f8c3486e77a9bc7cd0d06cdb92523f490`](https://github.com/NixOS/nixpkgs/commit/fb9ada5f8c3486e77a9bc7cd0d06cdb92523f490)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981504433/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s6c9mpfxzc8rqafzl2d2zp33q75c36bm-way-displays-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- way-displays
