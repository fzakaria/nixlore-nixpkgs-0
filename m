From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mac-fdisk: vendor patches & fix build
Date: Sat, 14 Nov 2026 16:28:06 +0000
Message-ID: <588253.c6880656903@nixpkgs.nixlore.dev>
In-Reply-To: <588253@nixpkgs.nixlore.dev>
References: <588253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588253#issuecomment-6880656903
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 588253`
Commit: [`154f10511cf621d0de99f35cde45ac0cb33c0a1c`](https://github.com/NixOS/nixpkgs/commit/154f10511cf621d0de99f35cde45ac0cb33c0a1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/154f10511cf621d0de99f35cde45ac0cb33c0a1c..pull/588253/head))
Merge: [`20227be6c1c32f60ad3ddf50a07659354adf8a5d`](https://github.com/NixOS/nixpkgs/commit/20227be6c1c32f60ad3ddf50a07659354adf8a5d)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43615577423/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/dnfpkqvjsrrr6jsjh0kz7pxrjas9gy9c-mac-fdisk-0.1.16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mac-fdisk

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
