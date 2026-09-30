From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper-desktop: 2.9.1 -> 2.11.0
Date: Wed, 30 Sep 2026 14:57:31 +0000
Message-ID: <568451.c5913849467@nixpkgs.nixlore.dev>
In-Reply-To: <568451@nixpkgs.nixlore.dev>
References: <568451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568451#issuecomment-5913849467
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 568451`
Commit: [`03438f666c7c79e228edf43b05bd96890232a170`](https://github.com/NixOS/nixpkgs/commit/03438f666c7c79e228edf43b05bd96890232a170) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03438f666c7c79e228edf43b05bd96890232a170..pull/568451/head))
Merge: [`fbef5afa2c4979a9f39a6065890762bf209c3426`](https://github.com/NixOS/nixpkgs/commit/fbef5afa2c4979a9f39a6065890762bf209c3426)

Triggered by @TyceHerrman (22066434)
Logs: https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/36732473398/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tyceherrman.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tyceherrman.cachix.org-1:O9aBx1h2nl8aS3yd1i7HXf+dqceCRYWQka2TaEAmQI8=
  ' \
  /nix/store/3zmg9p8n9pvkk0mr4fkfx6cs85ml42jf-harper-desktop-2.11.0
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- harper-desktop
