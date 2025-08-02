From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.30.1 -> 2.31.0
Date: Sat, 02 Aug 2025 13:05:33 +0000
Message-ID: <430316.c3146491975@nixpkgs.nixlore.dev>
In-Reply-To: <430316@nixpkgs.nixlore.dev>
References: <430316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430316#issuecomment-3146491975
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430316`
Commit: [`8821112d5628cac5ce0b55dad0752740fe88cad6`](https://github.com/NixOS/nixpkgs/commit/8821112d5628cac5ce0b55dad0752740fe88cad6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8821112d5628cac5ce0b55dad0752740fe88cad6..pull/430316/head))
Merge: [`99ecf66d7ccb78957a72b27388e02a9365b849b2`](https://github.com/NixOS/nixpkgs/commit/99ecf66d7ccb78957a72b27388e02a9365b849b2)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16693803636

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430316-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5mi969r4drl9naqkzcd3q5wx9ck3havq-dua-2.31.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430316-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xdi0c7bdcv80lmbjkbkprwxrx5gjnfx5-dua-2.31.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430316-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x91qsspsyqr2wsdf03vjg6rm0v0y77xa-dua-2.31.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dua

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dua
