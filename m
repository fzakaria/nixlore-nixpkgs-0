From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyline: init at 1.11.0
Date: Wed, 25 Nov 2026 01:03:16 +0000
Message-ID: <538842.c7149158208@nixpkgs.nixlore.dev>
In-Reply-To: <538842@nixpkgs.nixlore.dev>
References: <538842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538842#issuecomment-7149158208
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 538842`
Commit: [`34734785b751eebad3eff1838dd03f55e6d522eb`](https://github.com/NixOS/nixpkgs/commit/34734785b751eebad3eff1838dd03f55e6d522eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34734785b751eebad3eff1838dd03f55e6d522eb..pull/538842/head))
Merge: [`99d9efc42934c0ca979d350cf40e1b27fc6dd387`](https://github.com/NixOS/nixpkgs/commit/99d9efc42934c0ca979d350cf40e1b27fc6dd387)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45522041285/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/nb8s8lc9bfmcrcybi133qvda80f5qfb8-flyline-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/z603jiqh9963s7ix98kpjylgxka4x7yh-flyline-1.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flyline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flyline
