From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc-health-probe: 0.4.53 -> 0.4.54
Date: Tue, 04 Aug 2026 15:03:02 +0000
Message-ID: <549161.c5180875684@nixpkgs.nixlore.dev>
In-Reply-To: <549161@nixpkgs.nixlore.dev>
References: <549161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549161#issuecomment-5180875684
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 549161`
Commit: [`d78d3f76f3cf7d74a3bce0f27e392548554a2310`](https://github.com/NixOS/nixpkgs/commit/d78d3f76f3cf7d74a3bce0f27e392548554a2310) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d78d3f76f3cf7d74a3bce0f27e392548554a2310..pull/549161/head))
Merge: [`8d356db4b9dd56980307c90090d09b4fe02cdbe0`](https://github.com/NixOS/nixpkgs/commit/8d356db4b9dd56980307c90090d09b4fe02cdbe0)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30921706340/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/s8l3vj1nk1nkqmda27xvdvr2vhrrbm5n-grpc-health-probe-0.4.54
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/x9ggsi0894bx7j80xbi1mwlay37q29ma-grpc-health-probe-0.4.54
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/frm2b6qskcs0f7nzpqs0w50r7sn228yw-grpc-health-probe-0.4.54
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- grpc-health-probe

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- grpc-health-probe

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- grpc-health-probe
