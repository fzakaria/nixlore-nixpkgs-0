From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshstack-cli: init at 0.10.0
Date: Tue, 24 Nov 2026 12:33:26 +0000
Message-ID: <571333.c7131602922@nixpkgs.nixlore.dev>
In-Reply-To: <571333@nixpkgs.nixlore.dev>
References: <571333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571333#issuecomment-7131602922
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 571333`
Commit: [`54dad6a4a78978436c3aca2243b659d69a9e9a27`](https://github.com/NixOS/nixpkgs/commit/54dad6a4a78978436c3aca2243b659d69a9e9a27) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54dad6a4a78978436c3aca2243b659d69a9e9a27..pull/571333/head))
Merge: [`ad92ffa01ad478501147052b8af76f375931c764`](https://github.com/NixOS/nixpkgs/commit/ad92ffa01ad478501147052b8af76f375931c764)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45393690362/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/jv3fjbxfxf77zws1z4h6f5jvj7dg262m-meshstack-cli-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2z2jiyfvh3n1drxyi0p7s8p5rj3zl529-meshstack-cli-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- meshstack-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- meshstack-cli
