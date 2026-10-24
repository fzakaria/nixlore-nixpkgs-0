From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: find drivers in /run/opengl-driver/lib
Date: Sat, 24 Oct 2026 18:25:14 +0000
Message-ID: <575154.c6387900999@nixpkgs.nixlore.dev>
In-Reply-To: <575154@nixpkgs.nixlore.dev>
References: <575154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575154#issuecomment-6387900999
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 575154 -p level-zero`
Commit: [`ace6019a376d0c8d85899730fa66452fbb92df7f`](https://github.com/NixOS/nixpkgs/commit/ace6019a376d0c8d85899730fa66452fbb92df7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ace6019a376d0c8d85899730fa66452fbb92df7f..pull/575154/head))
Merge: [`896028a549d452bf2297add4002e1131b0be96f7`](https://github.com/NixOS/nixpkgs/commit/896028a549d452bf2297add4002e1131b0be96f7)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40120307373/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2r51id3m6iza66775mrrs9vg9h1m5l6c-level-zero-1.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/asvs1s0bahh23gwc5swx5yigziay9n7f-level-zero-1.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- level-zero

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- level-zero
