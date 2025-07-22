From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.2.8 -> 6.2.10
Date: Tue, 22 Jul 2025 14:57:56 +0000
Message-ID: <427127.c3103207946@nixpkgs.nixlore.dev>
In-Reply-To: <427127@nixpkgs.nixlore.dev>
References: <427127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427127#issuecomment-3103207946
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427127`
Commit: [`4dee755166eb36889356f1661a599ad0b1a71f61`](https://github.com/NixOS/nixpkgs/commit/4dee755166eb36889356f1661a599ad0b1a71f61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4dee755166eb36889356f1661a599ad0b1a71f61..pull/427127/head))
Merge: [`602846119ae422fde45ef2b426166707062d0048`](https://github.com/NixOS/nixpkgs/commit/602846119ae422fde45ef2b426166707062d0048)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16447629729

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427127-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cz17wpgasc48lgpdnq9hwp4fry1crhnj-chhoto-url-6.2.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-427127-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kay675bl152handc6rl5bwm70jm9ajcs-chhoto-url-6.2.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-427127-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cq8in1pjxk05mrx5n62fiwm1clglqlzi-chhoto-url-6.2.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
