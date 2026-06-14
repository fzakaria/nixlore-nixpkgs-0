From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-linkcheck2: 0.12.0 -> 0.12.2
Date: Sun, 14 Jun 2026 02:46:01 +0000
Message-ID: <531531.c4700496647@nixpkgs.nixlore.dev>
In-Reply-To: <531531@nixpkgs.nixlore.dev>
References: <531531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531531#issuecomment-4700496647
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531531`
Commit: [`72cc0a0cd15c387c362a605256fa9d19d0425421`](https://github.com/NixOS/nixpkgs/commit/72cc0a0cd15c387c362a605256fa9d19d0425421) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72cc0a0cd15c387c362a605256fa9d19d0425421..pull/531531/head))
Merge: [`55033c64de48ec91f378b71b918a413776efb633`](https://github.com/NixOS/nixpkgs/commit/55033c64de48ec91f378b71b918a413776efb633)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27485961987/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d5sjvhzxrg8mh6dq02af8zalj2gnqx52-mdbook-linkcheck2-0.12.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7njy256lh1d3rv4ig1n4rhc5z85bfsa3-mdbook-linkcheck2-0.12.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/irrk3jdsjpsrl4gsp7d0blq46iygx4nf-mdbook-linkcheck2-0.12.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fz6xq4mna1j54378kbjhqnc21n74aw76-mdbook-linkcheck2-0.12.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mdbook-linkcheck2

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mdbook-linkcheck2

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mdbook-linkcheck2

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mdbook-linkcheck2
