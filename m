From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] par-lang: 0-unstable-2025-11-20 -> 0-unstable-2025-12-02
Date: Tue, 02 Dec 2025 21:30:14 +0000
Message-ID: <467271.c3604050561@nixpkgs.nixlore.dev>
In-Reply-To: <467271@nixpkgs.nixlore.dev>
References: <467271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467271#issuecomment-3604050561
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467271`
Commit: [`08dad38bd716e4b8f873596ae84cc0304cacd0e9`](https://github.com/NixOS/nixpkgs/commit/08dad38bd716e4b8f873596ae84cc0304cacd0e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08dad38bd716e4b8f873596ae84cc0304cacd0e9..pull/467271/head))
Merge: [`eb011e02777d22fa6ffaaf3831994db209842caa`](https://github.com/NixOS/nixpkgs/commit/eb011e02777d22fa6ffaaf3831994db209842caa)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19873550516

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467271-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jzjhqs22n2jg4r8ks91wc9iqp6936lp7-par-lang-0-unstable-2025-12-02
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467271-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/24gs3zn2p8ag1mrxklv19b57sic71j7y-par-lang-0-unstable-2025-12-02
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467271-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4hbl0w5i7ddv4i5hx8a9yxgaspg1mv0a-par-lang-0-unstable-2025-12-02
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467271-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w18fjvrkmf7xj0s2wddk7gkq6fhln9px-par-lang-0-unstable-2025-12-02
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
