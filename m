From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 1.2.0 -> 1.2.1
Date: Sat, 25 Apr 2026 23:28:48 +0000
Message-ID: <513514.c4320801248@nixpkgs.nixlore.dev>
In-Reply-To: <513514@nixpkgs.nixlore.dev>
References: <513514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513514#issuecomment-4320801248
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513514`
Commit: [`ea1a52aea9190c7cbbef1eca11d4167fd93f940a`](https://github.com/NixOS/nixpkgs/commit/ea1a52aea9190c7cbbef1eca11d4167fd93f940a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea1a52aea9190c7cbbef1eca11d4167fd93f940a..pull/513514/head))
Merge: [`f5d96bd8adbf4840c0337e06c8ca1ac51fa3217a`](https://github.com/NixOS/nixpkgs/commit/f5d96bd8adbf4840c0337e06c8ca1ac51fa3217a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24943081376

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513514-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ihyb5pcazcb8k8qvw8d9ppxpcw2sfvvf-ketesa-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513514-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hwms88lyqqs8f4mvk309nkazzipfm7fd-ketesa-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513514-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2x6xdksxmwjnfl9nls35v4w5f6alfsyg-ketesa-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ketesa
