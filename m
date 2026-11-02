From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript-language-server: 6.0.2 -> 6.0.3
Date: Mon, 02 Nov 2026 13:47:08 +0000
Message-ID: <582194.c6578777302@nixpkgs.nixlore.dev>
In-Reply-To: <582194@nixpkgs.nixlore.dev>
References: <582194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582194#issuecomment-6578777302
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582194`
Commit: [`cfb756b7db87ba96949d674b8ef424a75723c032`](https://github.com/NixOS/nixpkgs/commit/cfb756b7db87ba96949d674b8ef424a75723c032) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfb756b7db87ba96949d674b8ef424a75723c032..pull/582194/head))
Merge: [`5a286da9960d0a3935c57a0f303296d12cd23829`](https://github.com/NixOS/nixpkgs/commit/5a286da9960d0a3935c57a0f303296d12cd23829)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41455205368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/pn16xrpalb98k3qdjhw24py38yzlxxp0-typescript-language-server-6.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/g3vwgij8bma1ryc8kff038j99wa85im6-typescript-language-server-6.0.3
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

  :x: 1 package failed to build:

- typescript-language-server
