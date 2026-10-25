From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Sun, 25 Oct 2026 22:25:21 +0000
Message-ID: <489310.c6404238132@nixpkgs.nixlore.dev>
In-Reply-To: <489310@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#issuecomment-6404238132
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 489310`
Commit: [`2ada621d7df73619e578723a6d65adf5ac99903a`](https://github.com/NixOS/nixpkgs/commit/2ada621d7df73619e578723a6d65adf5ac99903a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2ada621d7df73619e578723a6d65adf5ac99903a..pull/489310/head))
Merge: [`af0f4d6912d5e4c0a9cb5af5454a967025b36158`](https://github.com/NixOS/nixpkgs/commit/af0f4d6912d5e4c0a9cb5af5454a967025b36158)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40239676677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/28sc2002vb5vkfzrcqfq9cqai8x3pbl5-aws-cloudformation-languageserver-1.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/3q9w6h664frfr94wq4b85s63xijiy2q6-aws-cloudformation-languageserver-1.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/sj74rw763b8awrbx158hwkxncpzb3bfa-aws-cloudformation-languageserver-1.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-cloudformation-languageserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-cloudformation-languageserver

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aws-cloudformation-languageserver
