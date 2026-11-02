From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccusage: 20.0.37 -> 20.0.47
Date: Mon, 02 Nov 2026 14:05:27 +0000
Message-ID: <582238.c6579152549@nixpkgs.nixlore.dev>
In-Reply-To: <582238@nixpkgs.nixlore.dev>
References: <582238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582238#issuecomment-6579152549
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582238`
Commit: [`64338b5afe75a9a8e73d11b74412cf5d362f9037`](https://github.com/NixOS/nixpkgs/commit/64338b5afe75a9a8e73d11b74412cf5d362f9037) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64338b5afe75a9a8e73d11b74412cf5d362f9037..pull/582238/head))
Merge: [`beaf2c21d09ec8d4fe5afe19c42024c504002a1f`](https://github.com/NixOS/nixpkgs/commit/beaf2c21d09ec8d4fe5afe19c42024c504002a1f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41457477735/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/84nnhysy13jk2r1h68s3v028x1zdjvhq-ccusage-20.0.47
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/8z5dvqh0663wxpxb1ph7a9jq9indrl0s-ccusage-20.0.47
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/j9qv0r9nii7hm5j536xrbg7yvqy4n9x1-ccusage-20.0.47
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ccusage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ccusage

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ccusage
