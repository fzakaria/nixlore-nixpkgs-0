From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octodns-providers.cloudflare: 1.1.0 -> 1.2.0
Date: Sun, 21 Jun 2026 06:23:36 +0000
Message-ID: <533794.c4761121133@nixpkgs.nixlore.dev>
In-Reply-To: <533794@nixpkgs.nixlore.dev>
References: <533794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533794#issuecomment-4761121133
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533794`
Commit: [`b75fa75644e3a18a06520063f858fa2f6266b95f`](https://github.com/NixOS/nixpkgs/commit/b75fa75644e3a18a06520063f858fa2f6266b95f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b75fa75644e3a18a06520063f858fa2f6266b95f..pull/533794/head))
Merge: [`48f599a98835e288fcdd37bccea14bd49367ae12`](https://github.com/NixOS/nixpkgs/commit/48f599a98835e288fcdd37bccea14bd49367ae12)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895604392/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/99zn73jyss8s0iqkaph4vgfvr05rw5aq-python3.13-octodns-cloudflare-1.2.0 \
  /nix/store/f9czrfnqr14phx83q9jn79bi7im00hyn-python3.13-octodns-cloudflare-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lwdmfxs6cwb4k7mv0bl0m18dvsdlr4i2-python3.13-octodns-cloudflare-1.2.0-dist \
  /nix/store/gii5i6a0dbgdlbb3b4l7xqscrwdq6f5c-python3.13-octodns-cloudflare-1.2.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ffiinywyjihmqdhzpycgb195633qa6ax-python3.13-octodns-cloudflare-1.2.0 \
  /nix/store/wp3h8yq12xaj87vvs53z9jfpzdlgzy3a-python3.13-octodns-cloudflare-1.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rfd8gdj204hwznpflppjl2w9ljghhhch-python3.13-octodns-cloudflare-1.2.0-dist \
  /nix/store/4k2l0lwqfm6l1y5jirrczvikcclpsjx1-python3.13-octodns-cloudflare-1.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- octodns-providers.cloudflare

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- octodns-providers.cloudflare

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- octodns-providers.cloudflare

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- octodns-providers.cloudflare
