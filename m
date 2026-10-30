From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voxinput: 1.0.0 -> 2.0.1
Date: Fri, 30 Oct 2026 17:13:33 +0000
Message-ID: <519489.c6528777825@nixpkgs.nixlore.dev>
In-Reply-To: <519489@nixpkgs.nixlore.dev>
References: <519489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519489#issuecomment-6528777825
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 519489 --eval local`
Commit: [`c2d9f1f0f9a175961d77fd030ffc006bca91c045`](https://github.com/NixOS/nixpkgs/commit/c2d9f1f0f9a175961d77fd030ffc006bca91c045) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2d9f1f0f9a175961d77fd030ffc006bca91c045..pull/519489/head))
Merge: [`060ad0144185f7c213950dd09f363a6042cb568d`](https://github.com/NixOS/nixpkgs/commit/060ad0144185f7c213950dd09f363a6042cb568d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41095367034/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ckbjsms747j4calg1h7yxcfya0q0pcan-voxinput-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/093wg2mk3yglgwps98p4f3f760ym2cpb-voxinput-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- voxinput

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- voxinput
