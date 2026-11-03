From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.18.5 -> 1.18.6
Date: Tue, 03 Nov 2026 05:05:16 +0000
Message-ID: <581892.c6595925025@nixpkgs.nixlore.dev>
In-Reply-To: <581892@nixpkgs.nixlore.dev>
References: <581892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581892#issuecomment-6595925025
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581892`
Commit: [`0240f78d8b0554db185c93797d71a92bba936c31`](https://github.com/NixOS/nixpkgs/commit/0240f78d8b0554db185c93797d71a92bba936c31) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0240f78d8b0554db185c93797d71a92bba936c31..pull/581892/head))
Merge: [`03448af54afd6da4d55152ea6ccaef2862c660ce`](https://github.com/NixOS/nixpkgs/commit/03448af54afd6da4d55152ea6ccaef2862c660ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41580985916/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vc6cfscpcx0rd55phsbba057gl6pfylm-qtox-1.18.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/va8d1dvc712wsb80g19dwalydf94v205-qtox-1.18.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qtox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qtox
