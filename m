From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.protego: 0.6.0 -> 0.6.1
Date: Sun, 14 Jun 2026 09:03:50 +0000
Message-ID: <531584.c4701271165@nixpkgs.nixlore.dev>
In-Reply-To: <531584@nixpkgs.nixlore.dev>
References: <531584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531584#issuecomment-4701271165
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531584 --package python314Packages.scrapy`
Commit: [`80b6ddbccc7e840fadd330489c179f5613a68177`](https://github.com/NixOS/nixpkgs/commit/80b6ddbccc7e840fadd330489c179f5613a68177) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80b6ddbccc7e840fadd330489c179f5613a68177..pull/531584/head))
Merge: [`1a471739e53d168dce2e216dcef083ddb3053876`](https://github.com/NixOS/nixpkgs/commit/1a471739e53d168dce2e216dcef083ddb3053876)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27493900071/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pm0rxnpn866x8h6d8v9mzvjhsmdz98mg-python3.14-scrapy-2.14.1 \
  /nix/store/z382y67gv58knkp5rc6vjfa9f5y3cpkx-python3.14-scrapy-2.14.1-dist
```
---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- python314Packages.scrapy
