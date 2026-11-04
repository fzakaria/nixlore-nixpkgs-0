From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.philips-sonicare-ble: init at 0.32.1, home-assistant-custom-lovelace-modules.toothbrush-card: init at 0.38.0
Date: Wed, 04 Nov 2026 01:34:46 +0000
Message-ID: <582493.c6620123452@nixpkgs.nixlore.dev>
In-Reply-To: <582493@nixpkgs.nixlore.dev>
References: <582493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582493#issuecomment-6620123452
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 582493`
Commit: [`59776409beef2b44e351b4f7677aed130985c075`](https://github.com/NixOS/nixpkgs/commit/59776409beef2b44e351b4f7677aed130985c075) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59776409beef2b44e351b4f7677aed130985c075..pull/582493/head))
Merge: [`735b3960831d344ab9833046845c132784fe1dd4`](https://github.com/NixOS/nixpkgs/commit/735b3960831d344ab9833046845c132784fe1dd4)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41753138103/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/bmnhfha145qrnxm21jax1gnfxzyqr4b7-toothbrush-card-0.38.0 \
  /nix/store/rcnvfjwsqqh6cf66m0wzy9vf01722s97-python3.14-mtheli-philips_sonicare_ble-0.32.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/mx6h988k1byx5wwgh7q9623k892hqw05-toothbrush-card-0.38.0 \
  /nix/store/skrj640v6nmss4p293351scxjqv7zb65-python3.14-mtheli-philips_sonicare_ble-0.32.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/7nj9scnvirkd3nrm2dy7cjw52xbzpzb8-toothbrush-card-0.38.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- home-assistant-custom-lovelace-modules.toothbrush-card
- home-assistant-custom-components.philips-sonicare-ble

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- home-assistant-custom-lovelace-modules.toothbrush-card
- home-assistant-custom-components.philips-sonicare-ble

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- home-assistant-custom-lovelace-modules.toothbrush-card
