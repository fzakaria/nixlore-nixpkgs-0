From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.7.28 -> 2025.7.29
Date: Wed, 30 Jul 2025 11:44:48 +0000
Message-ID: <429578.c3135929026@nixpkgs.nixlore.dev>
In-Reply-To: <429578@nixpkgs.nixlore.dev>
References: <429578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429578#issuecomment-3135929026
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429578`
Commit: [`6d8b2960a928f1a107f2009a93e084dae70678fd`](https://github.com/NixOS/nixpkgs/commit/6d8b2960a928f1a107f2009a93e084dae70678fd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d8b2960a928f1a107f2009a93e084dae70678fd..pull/429578/head))
Merge: [`7e083c97633dd9c9790443e6c2cc407a517799f5`](https://github.com/NixOS/nixpkgs/commit/7e083c97633dd9c9790443e6c2cc407a517799f5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16621367182

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429578-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/11yd5nzixlncv24921xj55awa6v4hzsp-olivetin-2025.7.29
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429578-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cflynkkb5pmgrsgb6pvhvm4jw46vsrk1-olivetin-2025.7.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429578-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4i12i9hrgxiwyy92ipa68k4nc7p2yr9l-olivetin-2025.7.29
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin
