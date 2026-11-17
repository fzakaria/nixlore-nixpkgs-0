From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 3.4.2 -> 3.5.0
Date: Tue, 17 Nov 2026 15:59:30 +0000
Message-ID: <589541.c6953348505@nixpkgs.nixlore.dev>
In-Reply-To: <589541@nixpkgs.nixlore.dev>
References: <589541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589541#issuecomment-6953348505
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589541`
Commit: [`286a83144624636a88af1e8caf8561f105236b53`](https://github.com/NixOS/nixpkgs/commit/286a83144624636a88af1e8caf8561f105236b53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/286a83144624636a88af1e8caf8561f105236b53..pull/589541/head))
Merge: [`95aad5a0f9ad83860c212fdb9ab8edadea2ea536`](https://github.com/NixOS/nixpkgs/commit/95aad5a0f9ad83860c212fdb9ab8edadea2ea536)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44112288898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/fa5yifbzwbqqg62mjrylrbgwr0yfgr51-paperless-ngx-3.5.0-dist \
  /nix/store/zzx2zm698h79r289am24nrkfbs5kw4g8-paperless-ngx-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/pczdr9gwkfwk9cf46z5ac032bkgsi040-paperless-ngx-3.5.0-dist \
  /nix/store/n3n0sxqgbw24gkf5zib6x7p92h10nxi4-paperless-ngx-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- paperless-ngx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- paperless-ngx
