From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 1.1.0 -> 1.2.0
Date: Fri, 17 Apr 2026 10:53:09 +0000
Message-ID: <510850.c4267396884@nixpkgs.nixlore.dev>
In-Reply-To: <510850@nixpkgs.nixlore.dev>
References: <510850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510850#issuecomment-4267396884
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510850`
Commit: [`b1e8f7cc5ddb43c184c87dcc14fced85f344ae0e`](https://github.com/NixOS/nixpkgs/commit/b1e8f7cc5ddb43c184c87dcc14fced85f344ae0e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1e8f7cc5ddb43c184c87dcc14fced85f344ae0e..pull/510850/head))
Merge: [`4168d03cb0c7aa9c86b6c2a5d1562e4372358eac`](https://github.com/NixOS/nixpkgs/commit/4168d03cb0c7aa9c86b6c2a5d1562e4372358eac)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24561209236

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510850-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jnm6pw8iii3kpg5ccx5kjnpzgq4l7v1r-ketesa-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510850-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/24sg4d0riqhqxd65v8qxyxg7n63pw1p3-ketesa-1.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510850-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qgippw3q8cwlixd4xrzkk3kpzk3ph55q-ketesa-1.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ketesa
