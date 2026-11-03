From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar: 2.1.0 -> 2.1.1
Date: Tue, 03 Nov 2026 04:47:17 +0000
Message-ID: <582178.c6595701782@nixpkgs.nixlore.dev>
In-Reply-To: <582178@nixpkgs.nixlore.dev>
References: <582178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582178#issuecomment-6595701782
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582178`
Commit: [`94ec617d1ffa70f1bb6864a1d4a7e1d44d0fcd4b`](https://github.com/NixOS/nixpkgs/commit/94ec617d1ffa70f1bb6864a1d4a7e1d44d0fcd4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94ec617d1ffa70f1bb6864a1d4a7e1d44d0fcd4b..pull/582178/head))
Merge: [`752a16c985dec1792ea38ffb7a9afe0f30f610ff`](https://github.com/NixOS/nixpkgs/commit/752a16c985dec1792ea38ffb7a9afe0f30f610ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41579381293/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/49rdcibvx9g3nfk9g8n53md4sqfq0hms-oscar-2.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mda1h7p2wy5i1p6vv0m0x1hw002dfihf-oscar-2.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oscar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oscar
