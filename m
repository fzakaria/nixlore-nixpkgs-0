From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.mqtt-vacuum-camera: 2026.11.0 -> 2026.12.0
Date: Wed, 09 Dec 2026 17:29:00 +0000
Message-ID: <599861.c7559975070@nixpkgs.nixlore.dev>
In-Reply-To: <599861@nixpkgs.nixlore.dev>
References: <599861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599861#issuecomment-7559975070
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 599861`
Commit: [`aabf9e897d71fa93c9cdc73b9b4e5f5eb5d54d91`](https://github.com/NixOS/nixpkgs/commit/aabf9e897d71fa93c9cdc73b9b4e5f5eb5d54d91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aabf9e897d71fa93c9cdc73b9b4e5f5eb5d54d91..pull/599861/head))
Merge: [`dc21fe6f8c007bd2a5fff8f1dc22dcadcaa41515`](https://github.com/NixOS/nixpkgs/commit/dc21fe6f8c007bd2a5fff8f1dc22dcadcaa41515)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/48361260751/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/l76c5yy3jrspx5cvdi3s9imksplbp15k-python3.14-valetudo-map-parser-0.3.7 \
  /nix/store/h54gjincbw9d20by40snkawmfmsahnyn-python3.13-valetudo-map-parser-0.3.7 \
  /nix/store/f4bci285ddrwmxqk5pxmrackwanap4sy-python3.13-valetudo-map-parser-0.3.7-dist \
  /nix/store/2gqy2nr8arv0xf1djy959hnym8s1g5sh-python3.14-valetudo-map-parser-0.3.7-dist \
  /nix/store/4458nbkpasxpwhwx0iw7205azyifmxzc-python3.14-sca075-mqtt_vacuum_camera-2026.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/zpz3m7gvvmsj63sa3qc5ji7mlx422vwg-python3.14-valetudo-map-parser-0.3.7-dist \
  /nix/store/gail4lf3yl4bqir0js5af4m1djyhnnfj-python3.13-valetudo-map-parser-0.3.7-dist \
  /nix/store/w7abyyx1k82n34wid0br6m1f2i6sbscz-python3.14-valetudo-map-parser-0.3.7 \
  /nix/store/p99rq7f7p38848vnvl4vc5g93i4jnj39-python3.14-sca075-mqtt_vacuum_camera-2026.12.0 \
  /nix/store/h476j100qsm61n4c0dqfr4i8m60x151w-python3.13-valetudo-map-parser-0.3.7
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.valetudo-map-parser
- home-assistant-custom-components.mqtt-vacuum-camera
- python313Packages.valetudo-map-parser

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.valetudo-map-parser
- home-assistant-custom-components.mqtt-vacuum-camera
- python313Packages.valetudo-map-parser
