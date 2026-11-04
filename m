From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archisteamfarm: 6.3.10.6 -> 6.3.11.7
Date: Wed, 04 Nov 2026 04:00:37 +0000
Message-ID: <582937.c6622175859@nixpkgs.nixlore.dev>
In-Reply-To: <582937@nixpkgs.nixlore.dev>
References: <582937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582937#issuecomment-6622175859
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582937`
Commit: [`82bf62759cc7a59a65909175af3f60e532e84b70`](https://github.com/NixOS/nixpkgs/commit/82bf62759cc7a59a65909175af3f60e532e84b70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82bf62759cc7a59a65909175af3f60e532e84b70..pull/582937/head))
Merge: [`22f4724e2008ff9c5279a10d580b232c33aecec2`](https://github.com/NixOS/nixpkgs/commit/22f4724e2008ff9c5279a10d580b232c33aecec2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41753108326/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/gyz2yqzmy8wmq5chw8dkb2spxicgv5mi-archisteamfarm-6.3.11.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/g48z92scz20ixcbmwspln56l255djjc9-archisteamfarm-6.3.11.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/agvld2zl0q3vil1i2svwavxqr7g04vy9-archisteamfarm-6.3.11.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- archisteamfarm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- archisteamfarm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- archisteamfarm
