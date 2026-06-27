From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sso-cli: 2.2.4 -> 2.3.1
Date: Sat, 27 Jun 2026 14:42:50 +0000
Message-ID: <536048.c4818488045@nixpkgs.nixlore.dev>
In-Reply-To: <536048@nixpkgs.nixlore.dev>
References: <536048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536048#issuecomment-4818488045
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536048`
Commit: [`ce613b393ef8953bd385d9defd99379380acee4d`](https://github.com/NixOS/nixpkgs/commit/ce613b393ef8953bd385d9defd99379380acee4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce613b393ef8953bd385d9defd99379380acee4d..pull/536048/head))
Merge: [`544d56f6e6e3c85382864489a85cb9ba9d8d21b9`](https://github.com/NixOS/nixpkgs/commit/544d56f6e6e3c85382864489a85cb9ba9d8d21b9)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28292103511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hsy9ix8z6qw31ps7yn9j7mb72vrij0a7-aws-sso-cli-2.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f36x1jbxaf0hy4qz0s23ispf303sw4z8-aws-sso-cli-2.3.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w3nklizkgppg9wl03dx0rpi0hzhlhysh-aws-sso-cli-2.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r9b4cc4rx99ajgvn6hpf2drxbcc59pim-aws-sso-cli-2.3.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aws-sso-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aws-sso-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aws-sso-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aws-sso-cli
