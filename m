From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergiraf: 0.15.0 -> 0.16.1
Date: Thu, 06 Nov 2025 17:02:30 +0000
Message-ID: <459199.c3498381087@nixpkgs.nixlore.dev>
In-Reply-To: <459199@nixpkgs.nixlore.dev>
References: <459199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459199#issuecomment-3498381087
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459199`
Commit: [`8b0dc86b3b385327ecae480de43c911fa66484c6`](https://github.com/NixOS/nixpkgs/commit/8b0dc86b3b385327ecae480de43c911fa66484c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b0dc86b3b385327ecae480de43c911fa66484c6..pull/459199/head))
Merge: [`c0f43bd083c46ae52afb92cabd8fc136ab844b7e`](https://github.com/NixOS/nixpkgs/commit/c0f43bd083c46ae52afb92cabd8fc136ab844b7e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19142838113

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459199-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/44rd6jnmkkjg6qssbha421gwpabav93m-mergiraf-0.16.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459199-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yf2kk9qb5c7qrg8jyw06igxn8skn508z-mergiraf-0.16.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459199-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ds8p9qcyx0nkbni0b779f2l3qqhrpwim-mergiraf-0.16.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459199-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gqgj17gm83g24jad0z0iwd7m38i7yyzq-mergiraf-0.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mergiraf

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mergiraf
