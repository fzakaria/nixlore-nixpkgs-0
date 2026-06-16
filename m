From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.1.131 -> 6.4.138
Date: Tue, 16 Jun 2026 18:24:50 +0000
Message-ID: <532357.c4721992283@nixpkgs.nixlore.dev>
In-Reply-To: <532357@nixpkgs.nixlore.dev>
References: <532357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532357#issuecomment-4721992283
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 532357 --package armitage`
Commit: [`2370d38af63d7911d5fab79410d819e9f09f066a`](https://github.com/NixOS/nixpkgs/commit/2370d38af63d7911d5fab79410d819e9f09f066a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2370d38af63d7911d5fab79410d819e9f09f066a..pull/532357/head))
Merge: [`51d0b295c9197476acca51c99d4a76a3e980dd23`](https://github.com/NixOS/nixpkgs/commit/51d0b295c9197476acca51c99d4a76a3e980dd23)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27634920162/attempts/1

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/14b7yc84wg5ad0ipp9f167vgz0hy4rbf-armitage-unstable-2022-12-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/76i6111mmaj18gwdgwk96h2k12wckm6c-armitage-unstable-2022-12-05
```
---
### `x86_64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- armitage

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- armitage
