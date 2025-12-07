From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] progress-tracker: 1.6 -> 1.7.1
Date: Sun, 07 Dec 2025 16:56:02 +0000
Message-ID: <468721.c3622526063@nixpkgs.nixlore.dev>
In-Reply-To: <468721@nixpkgs.nixlore.dev>
References: <468721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468721#issuecomment-3622526063
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468721`
Commit: [`561a9ccc36919289434d8fc2d4ce9ef410a40761`](https://github.com/NixOS/nixpkgs/commit/561a9ccc36919289434d8fc2d4ce9ef410a40761) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/561a9ccc36919289434d8fc2d4ce9ef410a40761..pull/468721/head))
Merge: [`25ed8f5f79273446579b26bcf7db1ca2a50ff742`](https://github.com/NixOS/nixpkgs/commit/25ed8f5f79273446579b26bcf7db1ca2a50ff742)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20007369890

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468721-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jb8nhhqnqpz9vpjn3q5nm36sqdz7iqw3-progress-tracker-1.7.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468721-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/azh5584za26fjjwdrdy25xvazz4rkj85-progress-tracker-1.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- progress-tracker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- progress-tracker
