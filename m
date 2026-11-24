From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wdt: 1.27.1612021-unstable-2026-11-02 -> 1.27.1612021-unstable-2026-11-12
Date: Tue, 24 Nov 2026 04:43:58 +0000
Message-ID: <592005.c7122287118@nixpkgs.nixlore.dev>
In-Reply-To: <592005@nixpkgs.nixlore.dev>
References: <592005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592005#issuecomment-7122287118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592005`
Commit: [`6d286b59f275ed68590422e01b9644d631203b9f`](https://github.com/NixOS/nixpkgs/commit/6d286b59f275ed68590422e01b9644d631203b9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d286b59f275ed68590422e01b9644d631203b9f..pull/592005/head))
Merge: [`a874560247b5ed2dbb2050d82b9257cab53d421e`](https://github.com/NixOS/nixpkgs/commit/a874560247b5ed2dbb2050d82b9257cab53d421e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45328137007/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ppqnj9y6k3nzl99h1j4h07f9yva3vgj-wdt-1.27.1612021-unstable-2026-11-12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wdt
