From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: 0.31.0 -> 0.32.0
Date: Wed, 17 Sep 2025 01:54:05 +0000
Message-ID: <443622.c3300905180@nixpkgs.nixlore.dev>
In-Reply-To: <443622@nixpkgs.nixlore.dev>
References: <443622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443622#issuecomment-3300905180
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443622`
Commit: [`740ab639a87b39910cb2460520466633dd31afa8`](https://github.com/NixOS/nixpkgs/commit/740ab639a87b39910cb2460520466633dd31afa8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/740ab639a87b39910cb2460520466633dd31afa8..pull/443622/head))
Merge: [`2089d4f6fbd61b4648db69852dc9f9e38429ee79`](https://github.com/NixOS/nixpkgs/commit/2089d4f6fbd61b4648db69852dc9f9e38429ee79)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17783710298

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443622-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5wbmbhwi8cj1abmqd6xi740g6gc03hqh-miniserve-0.32.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443622-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qxz1dqza0agk6hg3ifkx1yg0y94qy7ks-miniserve-0.32.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443622-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4p1fqw4jrdq8yf839b1981dszjrymrpm-miniserve-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443622-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qws7sv4b3kcbn89xrf6wprl762z4j6yj-miniserve-0.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miniserve

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- miniserve
