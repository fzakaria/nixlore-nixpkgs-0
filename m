From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] hedgedoc: 1.12.0 -> 1.12.3
Date: Tue, 01 Dec 2026 12:50:30 +0000
Message-ID: <596090.c7311724148@nixpkgs.nixlore.dev>
In-Reply-To: <596090@nixpkgs.nixlore.dev>
References: <596090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596090#issuecomment-7311724148
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 596090`
Commit: [`ab0e033af4d52728a8761e1ef4c325de8fb0f428`](https://github.com/NixOS/nixpkgs/commit/ab0e033af4d52728a8761e1ef4c325de8fb0f428) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab0e033af4d52728a8761e1ef4c325de8fb0f428..pull/596090/head))
Merge: [`6174b55809d615c5d8b66e362e764a7365ba8802`](https://github.com/NixOS/nixpkgs/commit/6174b55809d615c5d8b66e362e764a7365ba8802)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/46649213702/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/cgj43blb1pyrn4wc0c1nb6q82ksqy1aw-hedgedoc-1.12.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/4b8s1khphd38ix93p6j4qc6fcchciz0q-hedgedoc-1.12.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hedgedoc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hedgedoc
