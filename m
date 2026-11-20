From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remnote: 1.29.7 -> 1.30.4
Date: Fri, 20 Nov 2026 20:39:11 +0000
Message-ID: <590805.c7050081808@nixpkgs.nixlore.dev>
In-Reply-To: <590805@nixpkgs.nixlore.dev>
References: <590805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590805#issuecomment-7050081808
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590805`
Commit: [`3d1b317f92e16efd0eb8932b939a38b2d4659b7d`](https://github.com/NixOS/nixpkgs/commit/3d1b317f92e16efd0eb8932b939a38b2d4659b7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d1b317f92e16efd0eb8932b939a38b2d4659b7d..pull/590805/head))
Merge: [`7b889ff41786f76e60cbf2c7c5206caa931037c8`](https://github.com/NixOS/nixpkgs/commit/7b889ff41786f76e60cbf2c7c5206caa931037c8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812793205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ccyw02xdl795xy7xzj4p110pbvw044n-remnote-1.30.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- remnote
