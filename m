From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: 8.0.2 -> 8.0.3
Date: Thu, 25 Jun 2026 08:33:39 +0000
Message-ID: <535183.c4797337270@nixpkgs.nixlore.dev>
In-Reply-To: <535183@nixpkgs.nixlore.dev>
References: <535183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535183#issuecomment-4797337270
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535183`
Commit: [`d54b79f2a3e0d08c7da09a09a158673654604812`](https://github.com/NixOS/nixpkgs/commit/d54b79f2a3e0d08c7da09a09a158673654604812) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d54b79f2a3e0d08c7da09a09a158673654604812..pull/535183/head))
Merge: [`d11d99bed7da132a4c3851c63f9ac1d12c4d8d38`](https://github.com/NixOS/nixpkgs/commit/d11d99bed7da132a4c3851c63f9ac1d12c4d8d38)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28157164301/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0kv4cvwwd7smnisam51jnhxcqnf5jrc4-anydesk-8.0.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xyj67wvwihyap8l6lf3a0r25mvd35ln2-anydesk-8.0.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anydesk

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anydesk

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
