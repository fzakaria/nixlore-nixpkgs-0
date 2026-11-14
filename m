From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cecdaemon: 1.0.0-unstable-2025-11-12 -> 1.0.0
Date: Sat, 14 Nov 2026 22:39:08 +0000
Message-ID: <588178.c6885314755@nixpkgs.nixlore.dev>
In-Reply-To: <588178@nixpkgs.nixlore.dev>
References: <588178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588178#issuecomment-6885314755
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588178`
Commit: [`f1b843a8f1e4ca91b5c852195502d353d494e0df`](https://github.com/NixOS/nixpkgs/commit/f1b843a8f1e4ca91b5c852195502d353d494e0df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1b843a8f1e4ca91b5c852195502d353d494e0df..pull/588178/head))
Merge: [`e248b095f98ed744c9313a623404bd7f2526b9f0`](https://github.com/NixOS/nixpkgs/commit/e248b095f98ed744c9313a623404bd7f2526b9f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43649013760/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kj80pj2z98kg68b23g5s539j3f4vxa6a-cecdaemon-1.0.0-dist \
  /nix/store/4d4pz2zwfz3a232bbbb8cmmd2kyr6q3k-cecdaemon-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1q5354l3y45mm77j0h9hqxdailj62bc-cecdaemon-1.0.0-dist \
  /nix/store/frq716b54b80y7qpf5kx2xg4bmq6zxbs-cecdaemon-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cecdaemon

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cecdaemon
