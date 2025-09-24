From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtp4dev: 3.10.1 -> 3.10.2
Date: Wed, 24 Sep 2025 05:58:49 +0000
Message-ID: <445710.c3326656087@nixpkgs.nixlore.dev>
In-Reply-To: <445710@nixpkgs.nixlore.dev>
References: <445710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445710#issuecomment-3326656087
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445710`
Commit: [`87f49aed8075e600a7e2b0cdbdd10b52d4608907`](https://github.com/NixOS/nixpkgs/commit/87f49aed8075e600a7e2b0cdbdd10b52d4608907) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87f49aed8075e600a7e2b0cdbdd10b52d4608907..pull/445710/head))
Merge: [`f0cc09950e45b383df03f226637c53352d671b93`](https://github.com/NixOS/nixpkgs/commit/f0cc09950e45b383df03f226637c53352d671b93)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17967410926

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445710-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p2jrv9c9livip3rm9lgiwlqawsh0fqzn-smtp4dev-3.10.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-445710-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pndihf6w5qqxrarj2mra10nn3spkqs2r-smtp4dev-3.10.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445710-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8wniin92a1qxbzhva81rh0mnayk4vi5x-smtp4dev-3.10.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-445710-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rqd6sp4pidkrryvq191859ill5wr7swy-smtp4dev-3.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
