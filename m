From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add libxkbcommon to libraries
Date: Wed, 30 Sep 2026 06:54:08 +0000
Message-ID: <568508.c5905835552@nixpkgs.nixlore.dev>
In-Reply-To: <568508@nixpkgs.nixlore.dev>
References: <568508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568508#issuecomment-5905835552
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568508`
Commit: [`83839bbf26407522540d6e682dbffc6cb6a424c8`](https://github.com/NixOS/nixpkgs/commit/83839bbf26407522540d6e682dbffc6cb6a424c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83839bbf26407522540d6e682dbffc6cb6a424c8..pull/568508/head))
Merge: [`1405bb8b3c22720b5a239aa7847ed5b6f05be481`](https://github.com/NixOS/nixpkgs/commit/1405bb8b3c22720b5a239aa7847ed5b6f05be481)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/36680356212/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/98bj1vc7d7mm4ybx0rv23jxj1v0xqbl3-prismlauncher-11.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wy2jqsv5w7521yphdgy29kaxv2lz4vhx-prismlauncher-11.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prismlauncher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prismlauncher

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
