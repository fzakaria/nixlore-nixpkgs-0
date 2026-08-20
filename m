From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orion-browser: 149 -> 151
Date: Thu, 20 Aug 2026 05:47:33 +0000
Message-ID: <554601.c5351893556@nixpkgs.nixlore.dev>
In-Reply-To: <554601@nixpkgs.nixlore.dev>
References: <554601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554601#issuecomment-5351893556
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554601`
Commit: [`218e1998760221f551df5da730cc862ccaf7a7c1`](https://github.com/NixOS/nixpkgs/commit/218e1998760221f551df5da730cc862ccaf7a7c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/218e1998760221f551df5da730cc862ccaf7a7c1..pull/554601/head))
Merge: [`143a2e2a7a4f0ac9e7c1bbdd1f7c5267fc83255e`](https://github.com/NixOS/nixpkgs/commit/143a2e2a7a4f0ac9e7c1bbdd1f7c5267fc83255e)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/32336291451/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x31cp4w2qlcsgdlh9z6n5a8z6adqz1sv-orion-browser-151
```
---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- orion-browser
