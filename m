From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprwhspr-rs: 0.3.30 -> 0.3.31
Date: Mon, 22 Jun 2026 00:57:21 +0000
Message-ID: <534083.c4763872200@nixpkgs.nixlore.dev>
In-Reply-To: <534083@nixpkgs.nixlore.dev>
References: <534083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534083#issuecomment-4763872200
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534083`
Commit: [`aef23e203deee9fa27b5e5b17562945e6cddac3e`](https://github.com/NixOS/nixpkgs/commit/aef23e203deee9fa27b5e5b17562945e6cddac3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aef23e203deee9fa27b5e5b17562945e6cddac3e..pull/534083/head))
Merge: [`506cef924f4d3ead30a8cb193ea173e4a324880a`](https://github.com/NixOS/nixpkgs/commit/506cef924f4d3ead30a8cb193ea173e4a324880a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27922944758/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iv12s3m8d9kwxv5caqy11kra40pc7vrw-hyprwhspr-rs-0.3.31
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w799qzzz2pdayrihpz9bvbwjiqi7lscq-hyprwhspr-rs-0.3.31
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hyprwhspr-rs

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hyprwhspr-rs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
