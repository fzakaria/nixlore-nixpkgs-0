From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thruster: init at 0.1.19
Date: Thu, 12 Mar 2026 13:11:37 +0000
Message-ID: <488532.c4046647245@nixpkgs.nixlore.dev>
In-Reply-To: <488532@nixpkgs.nixlore.dev>
References: <488532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488532#issuecomment-4046647245
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488532`
Commit: [`df7b0bc985d51a27766aa275cafe77095c93ee4f`](https://github.com/NixOS/nixpkgs/commit/df7b0bc985d51a27766aa275cafe77095c93ee4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df7b0bc985d51a27766aa275cafe77095c93ee4f..pull/488532/head))
Merge: [`5f3b721ebc3d73ede5ab2d0addb7109e23a8754a`](https://github.com/NixOS/nixpkgs/commit/5f3b721ebc3d73ede5ab2d0addb7109e23a8754a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23003413177

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488532-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/13lbjymfxx6hi1bz03ibdn4xs8dr42ib-thruster-0.1.19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488532-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dqssh4zhkd12zirzzxqzi4nkm1nkxmjf-thruster-0.1.19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488532-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wjv2sqj5yzb5xsn5fmqd3cfy5wmx2d1r-thruster-0.1.19
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- thruster

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- thruster

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- thruster
