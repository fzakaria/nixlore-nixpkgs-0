From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clorinde: 1.0.0 -> 1.0.1
Date: Sat, 02 Aug 2025 13:04:35 +0000
Message-ID: <430364.c3146491615@nixpkgs.nixlore.dev>
In-Reply-To: <430364@nixpkgs.nixlore.dev>
References: <430364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430364#issuecomment-3146491615
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430364`
Commit: [`3a00589790aaa14d54841aea29982db7c99d4e2e`](https://github.com/NixOS/nixpkgs/commit/3a00589790aaa14d54841aea29982db7c99d4e2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a00589790aaa14d54841aea29982db7c99d4e2e..pull/430364/head))
Merge: [`4f863420372f58ac000dd5c82be1b78245d93522`](https://github.com/NixOS/nixpkgs/commit/4f863420372f58ac000dd5c82be1b78245d93522)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16693784715

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430364-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xq2aq85ivi9g6bm17c5m3w08xv43aqk4-clorinde-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430364-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6a93df3sq7c50p21v46c93a3jdqj7ykc-clorinde-1.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430364-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9rycg7xr4bq2ss81qj50s2qdaiipf3ys-clorinde-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clorinde

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- clorinde
