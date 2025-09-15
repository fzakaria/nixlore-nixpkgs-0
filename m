From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-cli: 5.0.5 -> 5.1.0
Date: Mon, 15 Sep 2025 18:51:02 +0000
Message-ID: <443238.c3293491989@nixpkgs.nixlore.dev>
In-Reply-To: <443238@nixpkgs.nixlore.dev>
References: <443238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443238#issuecomment-3293491989
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443238`
Commit: [`1f43dd1afe7b2b4b0eeee2c80e90b4284c56eb54`](https://github.com/NixOS/nixpkgs/commit/1f43dd1afe7b2b4b0eeee2c80e90b4284c56eb54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f43dd1afe7b2b4b0eeee2c80e90b4284c56eb54..pull/443238/head))
Merge: [`ae756fca261670caf2c398909e96ca94ec1d0859`](https://github.com/NixOS/nixpkgs/commit/ae756fca261670caf2c398909e96ca94ec1d0859)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17743133016

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443238-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jm6nl6bwd6alxhm3f9yyncq3kavrnlci-cloudflare-cli-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443238-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n0i96xgfyq0z8pnfkv2mfb4i4b4hvdg8-cloudflare-cli-5.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443238-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nbfqzm83cmy04zipgpbf9kwwlz9y21av-cloudflare-cli-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443238-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sw8p05qvhvrlvgdj91vm4j25bnvncvvv-cloudflare-cli-5.1.0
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
