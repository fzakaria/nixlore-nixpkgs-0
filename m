From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlinkhub: 0.8.4 -> 0.8.8
Date: Sat, 20 Jun 2026 15:23:52 +0000
Message-ID: <533618.c4758730128@nixpkgs.nixlore.dev>
In-Reply-To: <533618@nixpkgs.nixlore.dev>
References: <533618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533618#issuecomment-4758730128
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533618`
Commit: [`1152a503044067297b5d65f08d0d65ee703b20ed`](https://github.com/NixOS/nixpkgs/commit/1152a503044067297b5d65f08d0d65ee703b20ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1152a503044067297b5d65f08d0d65ee703b20ed..pull/533618/head))
Merge: [`5bebd5c25fc57d632bcc6b6310bdbee40e487275`](https://github.com/NixOS/nixpkgs/commit/5bebd5c25fc57d632bcc6b6310bdbee40e487275)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27875312648/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lwkrn4hq8rzblqyx7xks4rn3cjm2x91d-openlinkhub-0.8.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wzrdkxgcyz05bqks4mpq6li0ljmzgfsw-openlinkhub-0.8.8
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- openlinkhub

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- openlinkhub

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
