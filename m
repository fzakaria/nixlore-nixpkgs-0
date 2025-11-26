From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: init at 0-unstable-2025-11-20
Date: Wed, 26 Nov 2025 19:10:28 +0000
Message-ID: <464135.c3582828561@nixpkgs.nixlore.dev>
In-Reply-To: <464135@nixpkgs.nixlore.dev>
References: <464135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464135#issuecomment-3582828561
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464135`
Commit: [`9d4537058e73e88b7b03097ab24e000d95700f75`](https://github.com/NixOS/nixpkgs/commit/9d4537058e73e88b7b03097ab24e000d95700f75) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d4537058e73e88b7b03097ab24e000d95700f75..pull/464135/head))
Merge: [`74a8d4c7ad73b4a39c7c42224305ddccd0b0eead`](https://github.com/NixOS/nixpkgs/commit/74a8d4c7ad73b4a39c7c42224305ddccd0b0eead)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19713972450

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464135-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vcy8vn4mj6sag14cz3y6fiy25xjmna36-par-lang-0-unstable-2025-11-20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464135-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rf2nkn92gxv0hscbmy27d6xazvlkfrlk-par-lang-0-unstable-2025-11-20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464135-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5anl2q7shb258cqxncmd170lrd7s02zg-par-lang-0-unstable-2025-11-20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464135-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8ika8h04gd4h8cf377kg83hkzldvlvc4-par-lang-0-unstable-2025-11-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- par-lang

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- par-lang
