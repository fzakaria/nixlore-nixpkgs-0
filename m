From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qovery-cli: 1.165.0 -> 1.166.0
Date: Fri, 26 Jun 2026 15:12:58 +0000
Message-ID: <535697.c4810848134@nixpkgs.nixlore.dev>
In-Reply-To: <535697@nixpkgs.nixlore.dev>
References: <535697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535697#issuecomment-4810848134
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535697`
Commit: [`48f6a2b67bfa72de5518402c13a5cb2477781310`](https://github.com/NixOS/nixpkgs/commit/48f6a2b67bfa72de5518402c13a5cb2477781310) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48f6a2b67bfa72de5518402c13a5cb2477781310..pull/535697/head))
Merge: [`808ca4cbb41ddbe85652738434a85d1214f4126d`](https://github.com/NixOS/nixpkgs/commit/808ca4cbb41ddbe85652738434a85d1214f4126d)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28246405697/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7ydhy6hlhacgp36q5mfi4skpyh3a262k-qovery-cli-1.166.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jf98p58kh046f4a4sfz1qphgvsqr9nwf-qovery-cli-1.166.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mha8qdg01pppakc4znkwjklgzbsisnlb-qovery-cli-1.166.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yw9j69in8wdp6c5gmq0qxf9lrn69yhwq-qovery-cli-1.166.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- qovery-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- qovery-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- qovery-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- qovery-cli
