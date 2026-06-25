From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlever: 0.5.47 -> 0.5.48
Date: Thu, 25 Jun 2026 10:57:10 +0000
Message-ID: <535205.c4798498979@nixpkgs.nixlore.dev>
In-Reply-To: <535205@nixpkgs.nixlore.dev>
References: <535205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535205#issuecomment-4798498979
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535205`
Commit: [`47cc1443c3f48206f7fbae8a4c5c334caf692ffb`](https://github.com/NixOS/nixpkgs/commit/47cc1443c3f48206f7fbae8a4c5c334caf692ffb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47cc1443c3f48206f7fbae8a4c5c334caf692ffb..pull/535205/head))
Merge: [`a0d1e8cb1d5a25cc79f9814919161ec85dc1f21f`](https://github.com/NixOS/nixpkgs/commit/a0d1e8cb1d5a25cc79f9814919161ec85dc1f21f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28160311426/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/8nhm45yyldri5gjlwgn1yfi0i1vqss3q-qlever-0.5.48
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5nzkq2c2xi4lwby9qbljqkvjaxgv0gc1-qlever-0.5.48
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6nagg7wy9hn70y0zxj87nis2kpx8g4kj-qlever-0.5.48
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1s19sgjrj9115f580r735lpbk90fp98j-qlever-0.5.48
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- qlever

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- qlever

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- qlever

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- qlever
