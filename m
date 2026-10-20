From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unionfs-fuse: 3.7 -> 3.8
Date: Tue, 20 Oct 2026 07:22:36 +0000
Message-ID: <574218.c6285650501@nixpkgs.nixlore.dev>
In-Reply-To: <574218@nixpkgs.nixlore.dev>
References: <574218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574218#issuecomment-6285650501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574218`
Commit: [`540a251093090dd62756b879263ab7db02443e77`](https://github.com/NixOS/nixpkgs/commit/540a251093090dd62756b879263ab7db02443e77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/540a251093090dd62756b879263ab7db02443e77..pull/574218/head))
Merge: [`83cb9b5748a723ab2a22acbb9b52293fcb12c562`](https://github.com/NixOS/nixpkgs/commit/83cb9b5748a723ab2a22acbb9b52293fcb12c562)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39383299785/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lahx1s0c1gb3p63xgb93pqh7k2m2wal9-unionfs-fuse-3.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g14xw6bxbf88302hh5r68vdb4l9xkxna-unionfs-fuse-3.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unionfs-fuse

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unionfs-fuse

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
