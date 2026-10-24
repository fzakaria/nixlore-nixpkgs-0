From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pear-desktop: bump electron to 44
Date: Sat, 24 Oct 2026 18:50:32 +0000
Message-ID: <576890.c6388159760@nixpkgs.nixlore.dev>
In-Reply-To: <576890@nixpkgs.nixlore.dev>
References: <576890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576890#issuecomment-6388159760
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`188f101`](https://github.com/Defelo/nixpkgs-review-gha/commit/188f101b7b9390c21142c4e0dca1894707391690))

Command: `nixpkgs-review pr 576890`
Commit: [`dc9e617a7004b96375ffc796d73bcb8166dd5d4a`](https://github.com/NixOS/nixpkgs/commit/dc9e617a7004b96375ffc796d73bcb8166dd5d4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc9e617a7004b96375ffc796d73bcb8166dd5d4a..pull/576890/head))
Merge: [`a199cc01234eaaa5dfa44ba930d896a49639944b`](https://github.com/NixOS/nixpkgs/commit/a199cc01234eaaa5dfa44ba930d896a49639944b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40121685286/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/vc06klvihp7y3x7zyxpfv8daga3jj01x-pear-desktop-3.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/2i4bym3p5m2hwsvvp3bbl05y86pnn807-pear-desktop-3.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/95rn9vy61lmxl4804vr5gkpkfva49j0x-pear-desktop-3.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pear-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pear-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pear-desktop
