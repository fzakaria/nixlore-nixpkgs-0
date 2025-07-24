From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.0 -> 1.21.3
Date: Thu, 24 Jul 2025 17:36:12 +0000
Message-ID: <427817.c3114293989@nixpkgs.nixlore.dev>
In-Reply-To: <427817@nixpkgs.nixlore.dev>
References: <427817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427817#issuecomment-3114293989
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427817`
Commit: [`24553b8791ea7cf0539dbfa843122a57a28e857e`](https://github.com/NixOS/nixpkgs/commit/24553b8791ea7cf0539dbfa843122a57a28e857e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24553b8791ea7cf0539dbfa843122a57a28e857e..pull/427817/head))
Merge: [`db806d40caec4d35d4eccd6207299a7cf85dfef9`](https://github.com/NixOS/nixpkgs/commit/db806d40caec4d35d4eccd6207299a7cf85dfef9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16503555669

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427817-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5n0f95dsgf4s7kxlc6q9f6csxdza4vkr-anubis-1.21.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427817-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/knvlhxk2m8cr1295a6kcq7j45v0shfcx-anubis-1.21.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427817-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0rmgwsm0k4zycy2j1x9cjj9bqbmz35bc-anubis-1.21.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis
