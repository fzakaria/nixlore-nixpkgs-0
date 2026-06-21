From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.17.6-2 -> 1.17.9-1
Date: Sun, 21 Jun 2026 05:23:36 +0000
Message-ID: <533821.c4761006431@nixpkgs.nixlore.dev>
In-Reply-To: <533821@nixpkgs.nixlore.dev>
References: <533821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533821#issuecomment-4761006431
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533821`
Commit: [`98cd8658b3e160ea6010b9ef04c1f6de7a308d58`](https://github.com/NixOS/nixpkgs/commit/98cd8658b3e160ea6010b9ef04c1f6de7a308d58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98cd8658b3e160ea6010b9ef04c1f6de7a308d58..pull/533821/head))
Merge: [`1b7ab16647ee6c1574fa4ad94297c811b0b6298c`](https://github.com/NixOS/nixpkgs/commit/1b7ab16647ee6c1574fa4ad94297c811b0b6298c)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894533552/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/bqnjyrpa4373afjnwxhnk49bgmaljg2k-bilibili-1.17.9-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9llp6v1bmqj5gr67qirk3ryv1pnh1h32-bilibili-1.17.9-1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- bilibili

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- bilibili

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
