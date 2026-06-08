From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gr-dect2: init at 0-unstable-2025-03-16
Date: Mon, 08 Jun 2026 17:27:00 +0000
Message-ID: <499864.c4651617446@nixpkgs.nixlore.dev>
In-Reply-To: <499864@nixpkgs.nixlore.dev>
References: <499864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499864#issuecomment-4651617446
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c0eee72`](https://github.com/Defelo/nixpkgs-review-gha/commit/c0eee721f8fe0d42d8c4b6b2c358ade168f0c250))

Command: `nixpkgs-review pr 499864`
Commit: [`b9c2225ad4b2859f7dfa7e5af83ca000062d73fd`](https://github.com/NixOS/nixpkgs/commit/b9c2225ad4b2859f7dfa7e5af83ca000062d73fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9c2225ad4b2859f7dfa7e5af83ca000062d73fd..pull/499864/head))
Merge: [`d348399a5b6d2bd391bcf63c602802bb4daf291f`](https://github.com/NixOS/nixpkgs/commit/d348399a5b6d2bd391bcf63c602802bb4daf291f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27154946104

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qgy98bi80cgjhcixgklp64i79g2vwd3p-gr-dect2-0-unstable-2025-03-16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zp474dz4d2vg822byk6lzckvxga8lmg3-gr-dect2-0-unstable-2025-03-16
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gr-dect2

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gr-dect2
