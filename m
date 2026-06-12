From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dulwich: 1.2.1 -> 1.2.6
Date: Fri, 12 Jun 2026 12:25:27 +0000
Message-ID: <528874.c4691240149@nixpkgs.nixlore.dev>
In-Reply-To: <528874@nixpkgs.nixlore.dev>
References: <528874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528874#issuecomment-4691240149
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 528874 --package inventree`
Commit: [`0031bcfa22b0d3013a2ef33a1d608a576cfa95e0`](https://github.com/NixOS/nixpkgs/commit/0031bcfa22b0d3013a2ef33a1d608a576cfa95e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0031bcfa22b0d3013a2ef33a1d608a576cfa95e0..pull/528874/head))
Merge: [`500e4e69f65e6979f94dc89f08b49ee86abe703e`](https://github.com/NixOS/nixpkgs/commit/500e4e69f65e6979f94dc89f08b49ee86abe703e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27414384491/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/g57b8ipb7k0xlc5rf6x6gy94zfy2f29r-inventree-1.3.3 \
  /nix/store/pfpn8brdhqd1pzyzbw7pnda042kjissa-inventree-1.3.3-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- inventree
