From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 3.18.0 -> 3.18.2
Date: Sun, 14 Jun 2026 01:36:16 +0000
Message-ID: <531514.c4700355550@nixpkgs.nixlore.dev>
In-Reply-To: <531514@nixpkgs.nixlore.dev>
References: <531514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531514#issuecomment-4700355550
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531514`
Commit: [`37bca776d61047071f3c895bd085548b271dfedf`](https://github.com/NixOS/nixpkgs/commit/37bca776d61047071f3c895bd085548b271dfedf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/37bca776d61047071f3c895bd085548b271dfedf..pull/531514/head))
Merge: [`a34afd177a534261d2fde12eb030f83fea375da5`](https://github.com/NixOS/nixpkgs/commit/a34afd177a534261d2fde12eb030f83fea375da5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27484792824/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/50zxfiramlj6w3b4w1fdg3d4l2gy99k5-unityhub-3.18.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- unityhub

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
