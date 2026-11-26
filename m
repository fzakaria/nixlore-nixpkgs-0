From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] prosody: 13.0.7 -> 13.0.8
Date: Thu, 26 Nov 2026 14:57:05 +0000
Message-ID: <593667.c7195566902@nixpkgs.nixlore.dev>
In-Reply-To: <593667@nixpkgs.nixlore.dev>
References: <593667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593667#issuecomment-7195566902
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 593667`
Commit: [`ac37e4a122ee4b00bc95c9012a59c94d5f9d3077`](https://github.com/NixOS/nixpkgs/commit/ac37e4a122ee4b00bc95c9012a59c94d5f9d3077) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac37e4a122ee4b00bc95c9012a59c94d5f9d3077..pull/593667/head))
Merge: [`6e1cdc0a4e171f309306c6a8476685cbc641940c`](https://github.com/NixOS/nixpkgs/commit/6e1cdc0a4e171f309306c6a8476685cbc641940c)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45843630784/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/ij5m1asixa4hi9yr4whrhi0h9g16p6ql-prosody-13.0.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zcwh3g9i16c6v4hxfrdsdbjq4l9a1jnl-prosody-13.0.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prosody

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prosody
