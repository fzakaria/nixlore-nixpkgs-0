From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.21.0 -> 1.21.3
Date: Fri, 25 Jul 2025 16:46:53 +0000
Message-ID: <427817.c3119394750@nixpkgs.nixlore.dev>
In-Reply-To: <427817@nixpkgs.nixlore.dev>
References: <427817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427817#issuecomment-3119394750
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427817`
Commit: [`8857732f5a458874cdd95e591774fd5633b0c31b`](https://github.com/NixOS/nixpkgs/commit/8857732f5a458874cdd95e591774fd5633b0c31b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8857732f5a458874cdd95e591774fd5633b0c31b..pull/427817/head))
Merge: [`3514d7368493bfbab9295caadac90eae90a291dc`](https://github.com/NixOS/nixpkgs/commit/3514d7368493bfbab9295caadac90eae90a291dc)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16526945220

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427817-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fi58ibhx4b6j6vc4cddrkcfa07qjlm48-anubis-1.21.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427817-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rqcyn7l01h8mbripm9dbdn9icrvvv46l-anubis-1.21.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427817-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vjzij4cfy44fdh5yq085cf4i5n3asrrn-anubis-1.21.3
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
