From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: 2.10.11 -> 2.10.12
Date: Tue, 17 Nov 2026 13:55:27 +0000
Message-ID: <589264.c6950085397@nixpkgs.nixlore.dev>
In-Reply-To: <589264@nixpkgs.nixlore.dev>
References: <589264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589264#issuecomment-6950085397
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589264`
Commit: [`8a992f71ec631b0a6f8c93641da5bd979a735a81`](https://github.com/NixOS/nixpkgs/commit/8a992f71ec631b0a6f8c93641da5bd979a735a81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a992f71ec631b0a6f8c93641da5bd979a735a81..pull/589264/head))
Merge: [`aa3a84e7cfa76c392a3029d10398cfc30ab5e819`](https://github.com/NixOS/nixpkgs/commit/aa3a84e7cfa76c392a3029d10398cfc30ab5e819)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44094043507/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/iv3djrr659qsdz7kdq4p9abnx5idk7cm-music-assistant-2.10.12 \
  /nix/store/lz1gfk2n35brzzi5amn0921rgxasfh5n-airplay-cli-0.5.12 \
  /nix/store/awdnw1b6n02jli47dg30arfqlr71z51g-music-assistant-2.10.12-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/nf7glihjv7damxc6kcf2fnbxsnjrmws5-music-assistant-2.10.12 \
  /nix/store/09ng56j9hkmwas13sdrnzp6hs6n2w59m-music-assistant-2.10.12-dist \
  /nix/store/gn0h7n3ayracf5m8527ckzmw8k3dmwms-airplay-cli-0.5.12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- airplay-cli
- music-assistant

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- airplay-cli
- music-assistant
