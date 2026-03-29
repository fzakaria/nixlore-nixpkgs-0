From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.streamlit-folium: 0.26.2 -> 0.27.1
Date: Sun, 29 Mar 2026 02:14:09 +0000
Message-ID: <504417.c4149242490@nixpkgs.nixlore.dev>
In-Reply-To: <504417@nixpkgs.nixlore.dev>
References: <504417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504417#issuecomment-4149242490
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504417`
Commit: [`fee4beb0ea7af84f1c0cad2e2a3411f1a26b783c`](https://github.com/NixOS/nixpkgs/commit/fee4beb0ea7af84f1c0cad2e2a3411f1a26b783c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fee4beb0ea7af84f1c0cad2e2a3411f1a26b783c..pull/504417/head))
Merge: [`15e1c393e3935a1d8344a3c9939e3895853e5095`](https://github.com/NixOS/nixpkgs/commit/15e1c393e3935a1d8344a3c9939e3895853e5095)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699217862

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504417-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ygp5j9byxr8xv3kam4fv7v37k1cd2ci6-python3.13-streamlit-folium-0.27.1 \
  /nix/store/mwjagipjcncwg9pzvbiff0cz2agrasqk-python3.13-streamlit-folium-0.27.1-dist \
  /nix/store/nsdp85180m4ka8gyvpb9kj1325dfhsxh-python3.14-streamlit-folium-0.27.1 \
  /nix/store/g99mynikfkv0axfszphl0giaihyg75yi-python3.14-streamlit-folium-0.27.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504417-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ipipmlm43dgmh9arb83w400i8xd9hk46-python3.13-streamlit-folium-0.27.1 \
  /nix/store/y9b8ldiaq7nyzri30i29fqg072vzir1l-python3.13-streamlit-folium-0.27.1-dist \
  /nix/store/iq0gxys7vhd0g6krqf6zbvlnkqpx3nkw-python3.14-streamlit-folium-0.27.1 \
  /nix/store/ys39sx6dwl2qjfxcqcprsdz20avyxlk6-python3.14-streamlit-folium-0.27.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504417-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rkrl1gamdi00llasw9q166i29qhii7pk-python3.13-streamlit-folium-0.27.1 \
  /nix/store/phpq87m94qahp350p0gh1sbync3s8dpa-python3.13-streamlit-folium-0.27.1-dist \
  /nix/store/41igi47h9q80sips826pbssizp2gir63-python3.14-streamlit-folium-0.27.1 \
  /nix/store/bgg9s9mhix7f2vfx2x4cj84vnxi516gj-python3.14-streamlit-folium-0.27.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
