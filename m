From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-cli: 4.2.0 -> 5.0.5
Date: Sat, 13 Sep 2025 15:31:19 +0000
Message-ID: <442468.c3288528379@nixpkgs.nixlore.dev>
In-Reply-To: <442468@nixpkgs.nixlore.dev>
References: <442468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442468#issuecomment-3288528379
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442468`
Commit: [`ffd53dd5272390748d94c0a58db8ae9afb27db58`](https://github.com/NixOS/nixpkgs/commit/ffd53dd5272390748d94c0a58db8ae9afb27db58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffd53dd5272390748d94c0a58db8ae9afb27db58..pull/442468/head))
Merge: [`8ec1724a0b408458f1fbbe21d13557847fb804ca`](https://github.com/NixOS/nixpkgs/commit/8ec1724a0b408458f1fbbe21d13557847fb804ca)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17698439715

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442468-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6bqinc1r3lz3c2sb5lr9x050yjw3hl1v-cloudflare-cli-5.0.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442468-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rdyfmd1scbb4h93ycrav2lmqc5y3b88y-cloudflare-cli-5.0.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442468-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wv324ias189xxvffq973zgmpb7ag0cml-cloudflare-cli-5.0.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442468-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c2vhz1hy8d3wdslcdf1c6fhhpia6p0qm-cloudflare-cli-5.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflare-cli
