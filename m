From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdlfmt: 0.1.2 -> 0.1.3
Date: Wed, 27 Aug 2025 16:25:35 +0000
Message-ID: <437568.c3228904760@nixpkgs.nixlore.dev>
In-Reply-To: <437568@nixpkgs.nixlore.dev>
References: <437568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437568#issuecomment-3228904760
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437568`
Commit: [`acb1965167e21d96ea452400672c7188d35ef6ce`](https://github.com/NixOS/nixpkgs/commit/acb1965167e21d96ea452400672c7188d35ef6ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/acb1965167e21d96ea452400672c7188d35ef6ce..pull/437568/head))
Merge: [`bf0cf23f6f1ba7768adb97bab41d03a1a1e60a03`](https://github.com/NixOS/nixpkgs/commit/bf0cf23f6f1ba7768adb97bab41d03a1a1e60a03)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17272413762

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437568-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3vnnfbxms58nf6ny3ffgrk0wq0gr1g6p-kdlfmt-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-437568-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6vqgk36z9fira3rgl5vjry6xdlf0pqpr-kdlfmt-0.1.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437568-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g174kx6cf4zgq7fpr190g5lkif7plscy-kdlfmt-0.1.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-437568-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1q4p2p1q2hy6scmyaabfz97xxadn5w55-kdlfmt-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kdlfmt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kdlfmt

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kdlfmt
