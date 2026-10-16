From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper-desktop: 2.11.0 -> 2.13.0
Date: Fri, 16 Oct 2026 17:01:32 +0000
Message-ID: <574906.c6220573447@nixpkgs.nixlore.dev>
In-Reply-To: <574906@nixpkgs.nixlore.dev>
References: <574906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574906#issuecomment-6220573447
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574906`
Commit: [`6fed84c1e186f40f8be80e9e8c582c3afed52e05`](https://github.com/NixOS/nixpkgs/commit/6fed84c1e186f40f8be80e9e8c582c3afed52e05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fed84c1e186f40f8be80e9e8c582c3afed52e05..pull/574906/head))
Merge: [`1ae4851583255c20178e962248819bb012f19003`](https://github.com/NixOS/nixpkgs/commit/1ae4851583255c20178e962248819bb012f19003)

Triggered by @TyceHerrman (22066434)
Logs: https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/38935879165/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tyceherrman.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tyceherrman.cachix.org-1:O9aBx1h2nl8aS3yd1i7HXf+dqceCRYWQka2TaEAmQI8=
  ' \
  /nix/store/cyaxwsrrcgzaphjm4x3f33lx19r17mzk-harper-desktop-2.13.0
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- harper-desktop
