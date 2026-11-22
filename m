From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isolate: 2.5 -> 2.7
Date: Sun, 22 Nov 2026 17:54:34 +0000
Message-ID: <566739.c7083196516@nixpkgs.nixlore.dev>
In-Reply-To: <566739@nixpkgs.nixlore.dev>
References: <566739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566739#issuecomment-7083196516
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 566739`
Commit: [`97e43af39e44c41dedc25ecbf662bc18dafc1519`](https://github.com/NixOS/nixpkgs/commit/97e43af39e44c41dedc25ecbf662bc18dafc1519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97e43af39e44c41dedc25ecbf662bc18dafc1519..pull/566739/head))
Merge: [`311263f56fd15052337d46f2e94b06240281130a`](https://github.com/NixOS/nixpkgs/commit/311263f56fd15052337d46f2e94b06240281130a)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45051869768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/dqykcimms2l5c1nfykpsg9nbcm04lyjz-isolate-2.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/nc8qpxphlwf4g4qiizj1dp437dlgkwii-isolate-2.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- isolate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- isolate
