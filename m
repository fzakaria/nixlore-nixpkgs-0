From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt-atlantis-config: 1.21.1 -> 1.26.2, switch to maintained fork
Date: Wed, 25 Nov 2026 01:04:40 +0000
Message-ID: <590806.c7149181689@nixpkgs.nixlore.dev>
In-Reply-To: <590806@nixpkgs.nixlore.dev>
References: <590806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590806#issuecomment-7149181689
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 590806`
Commit: [`cdcee12b731740b95c85c5a71e2340dc43af35fd`](https://github.com/NixOS/nixpkgs/commit/cdcee12b731740b95c85c5a71e2340dc43af35fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdcee12b731740b95c85c5a71e2340dc43af35fd..pull/590806/head))
Merge: [`2185761aeba5a6bfcf4a47b94ed476ffe0172bd7`](https://github.com/NixOS/nixpkgs/commit/2185761aeba5a6bfcf4a47b94ed476ffe0172bd7)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45522312849/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/4lfrwm6wzi65v59d8hczf0lhf1vm5is6-terragrunt-atlantis-config-1.26.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/482kafdmfa0zx4lzicgwzb4r9nr7w3w1-terragrunt-atlantis-config-1.26.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- terragrunt-atlantis-config

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- terragrunt-atlantis-config
