From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] mdcat: 2.20.0 -> 2.20.2
Date: Wed, 25 Nov 2026 12:22:16 +0000
Message-ID: <593025.c7162281811@nixpkgs.nixlore.dev>
In-Reply-To: <593025@nixpkgs.nixlore.dev>
References: <593025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593025#issuecomment-7162281811
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 593025`
Commit: [`dc93ae930302c2ef5f49d3e0b8f8b8c83d611c66`](https://github.com/NixOS/nixpkgs/commit/dc93ae930302c2ef5f49d3e0b8f8b8c83d611c66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc93ae930302c2ef5f49d3e0b8f8b8c83d611c66..pull/593025/head))
Merge: [`ee902c5548d6d6d96c6612f645725b417988402f`](https://github.com/NixOS/nixpkgs/commit/ee902c5548d6d6d96c6612f645725b417988402f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45612368658/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/nwbwixallpsnz5w20mcbnbv99vn813hw-lumen-2.32.0 \
  /nix/store/3xscjdk7n7gi8385w4775r63phzszq6w-mdcat-2.20.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mdcat
- lumen
