From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerouting: 2.2.1 -> 2.2.2
Date: Wed, 06 May 2026 01:17:43 +0000
Message-ID: <517025.c4384404359@nixpkgs.nixlore.dev>
In-Reply-To: <517025@nixpkgs.nixlore.dev>
References: <517025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517025#issuecomment-4384404359
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517025`
Commit: [`f90ff76e0ee883453556153c3a8d2c53293c95a5`](https://github.com/NixOS/nixpkgs/commit/f90ff76e0ee883453556153c3a8d2c53293c95a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f90ff76e0ee883453556153c3a8d2c53293c95a5..pull/517025/head))
Merge: [`1358a09827b9bd5b9be25360e408cee7928317e6`](https://github.com/NixOS/nixpkgs/commit/1358a09827b9bd5b9be25360e408cee7928317e6)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/25411062994

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517025-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/sg4mn2s61gzg6571l8lyf3pl2wcilaxz-freerouting-2.2.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517025-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/80qcsn0fzj13w4qgx1gpgxmvnkm4vmj4-freerouting-2.2.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517025-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/pia7ib864cgkgd0a6gpxcan8db73d7fs-freerouting-2.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517025-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/dmjw16ng46s1hfdwpfa6c0hiy9awyx8d-freerouting-2.2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freerouting

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- freerouting

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- freerouting
