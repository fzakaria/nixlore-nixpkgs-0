From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net-news-wire: 7.1.3 -> 7.1.5
Date: Fri, 02 Oct 2026 16:53:39 +0000
Message-ID: <569503.c5957130849@nixpkgs.nixlore.dev>
In-Reply-To: <569503@nixpkgs.nixlore.dev>
References: <569503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569503#issuecomment-5957130849
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569503`
Commit: [`f36560724bab90d6957f912490fa19542c9ec762`](https://github.com/NixOS/nixpkgs/commit/f36560724bab90d6957f912490fa19542c9ec762) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f36560724bab90d6957f912490fa19542c9ec762..pull/569503/head))
Merge: [`d4098250597cdf65115b5abc5e3a4fee0221c9b1`](https://github.com/NixOS/nixpkgs/commit/d4098250597cdf65115b5abc5e3a4fee0221c9b1)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/37036281634/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/ci8w806ib6hli51j2k94ck4w35q2zb50-net-news-wire-7.1.5
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- net-news-wire
