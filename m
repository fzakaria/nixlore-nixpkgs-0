From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemdgenie: 0.99.0-unstable-2026-11-03 -> 0.99.0-unstable-2026-11-05
Date: Mon, 16 Nov 2026 22:20:40 +0000
Message-ID: <588438.c6931124490@nixpkgs.nixlore.dev>
In-Reply-To: <588438@nixpkgs.nixlore.dev>
References: <588438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588438#issuecomment-6931124490
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588438`
Commit: [`254f503e5cae473487af12d5be8274a1dadd051d`](https://github.com/NixOS/nixpkgs/commit/254f503e5cae473487af12d5be8274a1dadd051d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/254f503e5cae473487af12d5be8274a1dadd051d..pull/588438/head))
Merge: [`bde8d4d97bb6425af8c44c1fcf400059692ff7fa`](https://github.com/NixOS/nixpkgs/commit/bde8d4d97bb6425af8c44c1fcf400059692ff7fa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43968067422/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v4xl7lhyv4i1zvhl9v0lz9s933afjawv-systemdgenie-0.99.0-unstable-2026-11-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5vx1fxrxlqnlch7asfxc6bskm66x1ra-systemdgenie-0.99.0-unstable-2026-11-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- systemdgenie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- systemdgenie
