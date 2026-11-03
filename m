From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yap: 8.0.1-unstable-2025-10-27 -> 8.0.2-unstable-2026-10-28
Date: Tue, 03 Nov 2026 04:38:37 +0000
Message-ID: <582273.c6595594035@nixpkgs.nixlore.dev>
In-Reply-To: <582273@nixpkgs.nixlore.dev>
References: <582273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582273#issuecomment-6595594035
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582273`
Commit: [`67c432181ae5eb62a749ad4310422e9d01ec0943`](https://github.com/NixOS/nixpkgs/commit/67c432181ae5eb62a749ad4310422e9d01ec0943) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67c432181ae5eb62a749ad4310422e9d01ec0943..pull/582273/head))
Merge: [`22b28a7b5b2dfb24db02745056e27f72935e16c8`](https://github.com/NixOS/nixpkgs/commit/22b28a7b5b2dfb24db02745056e27f72935e16c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41578965055/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jspny99srgm7isd49d4dy98w2cn0wy14-yap-8.0.2-unstable-2026-10-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yap

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
