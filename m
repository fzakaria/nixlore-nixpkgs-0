From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aldente: 1.39.4 -> 1.40.3
Date: Thu, 03 Dec 2026 06:14:17 +0000
Message-ID: <596745.c7369611081@nixpkgs.nixlore.dev>
In-Reply-To: <596745@nixpkgs.nixlore.dev>
References: <596745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596745#issuecomment-7369611081
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 596745`
Commit: [`b28f2d500f5f451ed77b244633ae243def6e2ed6`](https://github.com/NixOS/nixpkgs/commit/b28f2d500f5f451ed77b244633ae243def6e2ed6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b28f2d500f5f451ed77b244633ae243def6e2ed6..pull/596745/head))
Merge: [`1478ca374d214ff8ce2ef9b82bac8aeb5b238e8b`](https://github.com/NixOS/nixpkgs/commit/1478ca374d214ff8ce2ef9b82bac8aeb5b238e8b)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/46942111722/attempts/3

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/fmh6l6ma53mybcyg7wn5vbsp6npvh06h-aldente-1.40.3
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aldente
