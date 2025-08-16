From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.8.2 -> 2.9
Date: Sat, 16 Aug 2025 12:38:41 +0000
Message-ID: <434219.c3193645554@nixpkgs.nixlore.dev>
In-Reply-To: <434219@nixpkgs.nixlore.dev>
References: <434219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434219#issuecomment-3193645554
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434219`
Commit: [`3cd767618811404d971a19e387ef8e7b523c4878`](https://github.com/NixOS/nixpkgs/commit/3cd767618811404d971a19e387ef8e7b523c4878) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cd767618811404d971a19e387ef8e7b523c4878..pull/434219/head))
Merge: [`9b918eda72cf10645a301059a4473d7d8689ff4e`](https://github.com/NixOS/nixpkgs/commit/9b918eda72cf10645a301059a4473d7d8689ff4e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17008379393

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434219-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/87d4di49g498jxmz76lkj4iz6q1q1rky-ncdu-2.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434219-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v70vfn13s1isc7fh24y381g9slk5a252-ncdu-2.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434219-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n3ajlf5gcl48akh2jp2h4ipbybz7icl5-ncdu-2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ncdu

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ncdu
