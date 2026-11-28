From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] iocaine: 3.5.1 -> 3.6.0; nam-shub-of-enki: 0-unstable-2026-08-16 -> 0-unstable-2026-11-13
Date: Sat, 28 Nov 2026 19:14:07 +0000
Message-ID: <594673.c7244391901@nixpkgs.nixlore.dev>
In-Reply-To: <594673@nixpkgs.nixlore.dev>
References: <594673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594673#issuecomment-7244391901
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 594673 --tests`
Commit: [`ac419e00d0fbb18429aa0704bf215574edc8bbd1`](https://github.com/NixOS/nixpkgs/commit/ac419e00d0fbb18429aa0704bf215574edc8bbd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac419e00d0fbb18429aa0704bf215574edc8bbd1..pull/594673/head))
Merge: [`f155d973daa98a22bc061da8a6c41ee8a068b812`](https://github.com/NixOS/nixpkgs/commit/f155d973daa98a22bc061da8a6c41ee8a068b812)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46179664663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8agjg2y3nb0qpdyfvkwpxbxwknxwji8b-nam-shub-of-enki-0-unstable-2026-11-13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hg0xzd23ff2xh04nbf3402riv7iylgwp-nam-shub-of-enki-0-unstable-2026-11-13
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nam-shub-of-enki

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nam-shub-of-enki

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
