From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 35.0.4 -> 35.0.5
Date: Wed, 09 Dec 2026 15:40:52 +0000
Message-ID: <599825.c7556584916@nixpkgs.nixlore.dev>
In-Reply-To: <599825@nixpkgs.nixlore.dev>
References: <599825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599825#issuecomment-7556584916
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 599825`
Commit: [`af05906d351c045e917312055d5c69a3c4dab993`](https://github.com/NixOS/nixpkgs/commit/af05906d351c045e917312055d5c69a3c4dab993) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af05906d351c045e917312055d5c69a3c4dab993..pull/599825/head))
Merge: [`ee25a126bce35b020a655777a607b85343ccfbbc`](https://github.com/NixOS/nixpkgs/commit/ee25a126bce35b020a655777a607b85343ccfbbc)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/48336342236/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/whhbp0962yfr8207dsh4ncr38552wy2n-nextcloud-client-35.0.5 \
  /nix/store/sp087fv72xyki0b88r9js7gxi6dyb1g6-nextcloud-client-35.0.5-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2f9r5jranvxbqslshivgvpz76p1dipa1-nextcloud-client-35.0.5-dev \
  /nix/store/5nzk0pnxjna7rka8al4lnad0n356wsrk-nextcloud-client-35.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-client

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nextcloud-client
