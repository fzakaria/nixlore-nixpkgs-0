From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluesky-pds: use nodejs_24
Date: Tue, 17 Nov 2026 13:31:46 +0000
Message-ID: <589455.c6949503784@nixpkgs.nixlore.dev>
In-Reply-To: <589455@nixpkgs.nixlore.dev>
References: <589455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589455#issuecomment-6949503784
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589455`
Commit: [`1d52cf411dd71aecefd4c243dc3bcd289ae2ca1d`](https://github.com/NixOS/nixpkgs/commit/1d52cf411dd71aecefd4c243dc3bcd289ae2ca1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d52cf411dd71aecefd4c243dc3bcd289ae2ca1d..pull/589455/head))
Merge: [`c089531c3be72d9de7f8a3d55538b1158c2dd6f0`](https://github.com/NixOS/nixpkgs/commit/c089531c3be72d9de7f8a3d55538b1158c2dd6f0)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44091509823/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/9lgixcxc48gmzvjlim4cc05n5insdsrd-pds-0.4.5051
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/7q2l4xkbmd8bmg68arji82rdal6xbh7x-pds-0.4.5051
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bluesky-pds

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bluesky-pds
