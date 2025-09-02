From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synapse-admin-etkecc: 0.11.1-etke45 -> 0.11.1-etke46
Date: Tue, 02 Sep 2025 18:54:15 +0000
Message-ID: <439675.c3246446735@nixpkgs.nixlore.dev>
In-Reply-To: <439675@nixpkgs.nixlore.dev>
References: <439675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439675#issuecomment-3246446735
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439675`
Commit: [`3dac25ef77886897bf6eecea0b5d2eb9a6a3450b`](https://github.com/NixOS/nixpkgs/commit/3dac25ef77886897bf6eecea0b5d2eb9a6a3450b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3dac25ef77886897bf6eecea0b5d2eb9a6a3450b..pull/439675/head))
Merge: [`2574ed97417ba0093218ab460ab42630bb054113`](https://github.com/NixOS/nixpkgs/commit/2574ed97417ba0093218ab460ab42630bb054113)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17412894089

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439675-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/61wmz2a84qn8mmndry69rmzb3abwja26-synapse-admin-etkecc-0.11.1-etke46
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439675-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hy3wbyfijycjjng1kcyvhync3s87qihw-synapse-admin-etkecc-0.11.1-etke46
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439675-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wpm97sdnikh5c89rw5ida00rg810i0qn-synapse-admin-etkecc-0.11.1-etke46
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439675-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ybrnyafry3x4yn22jqaykskfrg0w1gk1-synapse-admin-etkecc-0.11.1-etke46
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- synapse-admin-etkecc
