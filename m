From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-cli: 4.2.0 -> 5.0.5
Date: Fri, 12 Sep 2025 20:39:49 +0000
Message-ID: <442468.c3286762372@nixpkgs.nixlore.dev>
In-Reply-To: <442468@nixpkgs.nixlore.dev>
References: <442468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442468#issuecomment-3286762372
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 442468`
Commit: [`c29240604d33bba4d6911c6685863416c03ba141`](https://github.com/NixOS/nixpkgs/commit/c29240604d33bba4d6911c6685863416c03ba141) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c29240604d33bba4d6911c6685863416c03ba141..pull/442468/head))
Merge: [`da1ff37e1587fa81e87ada3e10617c288cf97bfe`](https://github.com/NixOS/nixpkgs/commit/da1ff37e1587fa81e87ada3e10617c288cf97bfe)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17685275283

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442468-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8xhjn9k59pjxinv891s271jbhv9zm8ab-cloudflare-cli-5.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-442468-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fy7h1mdh510hj82rlyjf231d0i99j0r2-cloudflare-cli-5.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442468-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ks06k1wy1mjsc7z8n4010i75p8q246r0-cloudflare-cli-5.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-442468-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ymckz8sapyib0vmcipwy0vy1mpfv4fy2-cloudflare-cli-5.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflare-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cloudflare-cli
