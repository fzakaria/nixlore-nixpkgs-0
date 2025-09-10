From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-job: init at 0.3.0
Date: Wed, 10 Sep 2025 12:25:24 +0000
Message-ID: <438378.c3274727227@nixpkgs.nixlore.dev>
In-Reply-To: <438378@nixpkgs.nixlore.dev>
References: <438378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438378#issuecomment-3274727227
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438378`
Commit: [`fefb74b5b28efb71c431d1d8219ec470baa4e5cb`](https://github.com/NixOS/nixpkgs/commit/fefb74b5b28efb71c431d1d8219ec470baa4e5cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fefb74b5b28efb71c431d1d8219ec470baa4e5cb..pull/438378/head))
Merge: [`1df2bb870caaf546275a9a7ebffafd9ba34d9325`](https://github.com/NixOS/nixpkgs/commit/1df2bb870caaf546275a9a7ebffafd9ba34d9325)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17613252280

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438378-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5hp05hwfxfl29lx0z2zpn333rk8jziv8-radicle-job-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-438378-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/04qk37a384hwi0hxn7w40yrl2vvpg5xs-radicle-job-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438378-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5rmdrplshsp5nvnbhk03bpyc4ag4i3il-radicle-job-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-438378-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5a56r50knvvgjrifi1fw9bwbdrxys8vr-radicle-job-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-job

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-job
