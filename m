From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-cli: init at 2.0.0
Date: Sun, 22 Nov 2026 17:45:25 +0000
Message-ID: <586962.c7083080404@nixpkgs.nixlore.dev>
In-Reply-To: <586962@nixpkgs.nixlore.dev>
References: <586962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586962#issuecomment-7083080404
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 586962`
Commit: [`87ac0e7e4d9828b7e786283fffcb27797850cf2c`](https://github.com/NixOS/nixpkgs/commit/87ac0e7e4d9828b7e786283fffcb27797850cf2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87ac0e7e4d9828b7e786283fffcb27797850cf2c..pull/586962/head))
Merge: [`ad8ed38ea109cb922a6aa4a3c30c745dc4809d10`](https://github.com/NixOS/nixpkgs/commit/ad8ed38ea109cb922a6aa4a3c30c745dc4809d10)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45050767419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/p7m9bbmd1sv44wj2niy5ss36w30752ds-gitea-cli-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/6cmqzbq13f68xqrs00s7i00zcpax7gyr-gitea-cli-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitea-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitea-cli
