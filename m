From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iina: 1.5.0 -> 1.5.2
Date: Wed, 02 Dec 2026 19:03:07 +0000
Message-ID: <596760.c7355547568@nixpkgs.nixlore.dev>
In-Reply-To: <596760@nixpkgs.nixlore.dev>
References: <596760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596760#issuecomment-7355547568
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596760`
Commit: [`568232d7a23ddebd8bac24b9ad1549f5b7fbe58a`](https://github.com/NixOS/nixpkgs/commit/568232d7a23ddebd8bac24b9ad1549f5b7fbe58a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/568232d7a23ddebd8bac24b9ad1549f5b7fbe58a..pull/596760/head))
Merge: [`cf7153723339748b7698c00d170a9f86c2c1b9ae`](https://github.com/NixOS/nixpkgs/commit/cf7153723339748b7698c00d170a9f86c2c1b9ae)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/46945372046/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/qr0vihbil4sxk9gqd3q63iq2r69hp315-iina-1.5.2
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- iina
