From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 6.0.2 -> 6.0.3
Date: Tue, 03 Nov 2026 00:11:12 +0000
Message-ID: <582194.c6591813781@nixpkgs.nixlore.dev>
In-Reply-To: <582194@nixpkgs.nixlore.dev>
References: <582194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582194#issuecomment-6591813781
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582194`
Commit: [`62cece41edc9b40f32c3fe7e875af6b033929074`](https://github.com/NixOS/nixpkgs/commit/62cece41edc9b40f32c3fe7e875af6b033929074) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62cece41edc9b40f32c3fe7e875af6b033929074..pull/582194/head))
Merge: [`9c33abb824d1842d8b0c50165c1738e63318763c`](https://github.com/NixOS/nixpkgs/commit/9c33abb824d1842d8b0c50165c1738e63318763c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41550300944/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/8sn0whi80afsnvncvsxs8awhfwy5s5km-typescript-language-server-6.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/7hx0xm0s6cihm572rn4fa53w9jsc2c0w-typescript-language-server-6.0.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/knfy782qp8csaagl3pd6cncrjd7spz44-typescript-language-server-6.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- typescript-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- typescript-language-server

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- typescript-language-server
