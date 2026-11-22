From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpipe: 24.10 -> 24.12
Date: Sun, 22 Nov 2026 20:08:14 +0000
Message-ID: <591654.c7084968991@nixpkgs.nixlore.dev>
In-Reply-To: <591654@nixpkgs.nixlore.dev>
References: <591654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591654#issuecomment-7084968991
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591654`
Commit: [`270f8fad5b40246d635b591fa59e86deca48bdf4`](https://github.com/NixOS/nixpkgs/commit/270f8fad5b40246d635b591fa59e86deca48bdf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/270f8fad5b40246d635b591fa59e86deca48bdf4..pull/591654/head))
Merge: [`2b6039e277793a88ec96543d6e076152bb6eb719`](https://github.com/NixOS/nixpkgs/commit/2b6039e277793a88ec96543d6e076152bb6eb719)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45064450210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b1d80nx763cvayc044hmj03j86la0qad-xpipe-24.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xpipe
