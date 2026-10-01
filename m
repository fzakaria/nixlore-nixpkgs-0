From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper-desktop: 2.11.0 -> 2.12.0
Date: Thu, 01 Oct 2026 23:05:01 +0000
Message-ID: <569216.c5942396766@nixpkgs.nixlore.dev>
In-Reply-To: <569216@nixpkgs.nixlore.dev>
References: <569216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569216#issuecomment-5942396766
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569216`
Commit: [`77add76ce3c5ad91a869eb3ea8e1d03400b1d46b`](https://github.com/NixOS/nixpkgs/commit/77add76ce3c5ad91a869eb3ea8e1d03400b1d46b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77add76ce3c5ad91a869eb3ea8e1d03400b1d46b..pull/569216/head))
Merge: [`9649a35724009e95f2a4a9045091572f5ec49dc0`](https://github.com/NixOS/nixpkgs/commit/9649a35724009e95f2a4a9045091572f5ec49dc0)

Triggered by @TyceHerrman (22066434)
Logs: https://github.com/TyceHerrman/nixpkgs-review-gha/actions/runs/36938300018/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tyceherrman.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tyceherrman.cachix.org-1:O9aBx1h2nl8aS3yd1i7HXf+dqceCRYWQka2TaEAmQI8=
  ' \
  /nix/store/0k6lrj6ajsr6w4amb7d497zk5myq981m-harper-desktop-2.12.0
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- harper-desktop
