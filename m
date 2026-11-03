From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpredict: 2.6 -> 2.7
Date: Tue, 03 Nov 2026 04:54:20 +0000
Message-ID: <581992.c6595788975@nixpkgs.nixlore.dev>
In-Reply-To: <581992@nixpkgs.nixlore.dev>
References: <581992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581992#issuecomment-6595788975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581992`
Commit: [`664c3b8dcb056339fc925d47b476ecc2eae3c13c`](https://github.com/NixOS/nixpkgs/commit/664c3b8dcb056339fc925d47b476ecc2eae3c13c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/664c3b8dcb056339fc925d47b476ecc2eae3c13c..pull/581992/head))
Merge: [`7c5409b034324650af28405c619fb02bc9095327`](https://github.com/NixOS/nixpkgs/commit/7c5409b034324650af28405c619fb02bc9095327)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41580504941/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpc74h4mc4arhqnnwwhk2a8iml723yxz-gpredict-2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ync2rga4m3zgdkgmgj9afvkd508m95px-gpredict-2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gpredict

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gpredict
