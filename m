From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtklock: 4.0.0 -> 5.0.0
Date: Fri, 30 Oct 2026 05:59:45 +0000
Message-ID: <579887.c6516121320@nixpkgs.nixlore.dev>
In-Reply-To: <579887@nixpkgs.nixlore.dev>
References: <579887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579887#issuecomment-6516121320
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579887`
Commit: [`eaea96e1f49c40a48a70ae67335bc913a3e44008`](https://github.com/NixOS/nixpkgs/commit/eaea96e1f49c40a48a70ae67335bc913a3e44008) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eaea96e1f49c40a48a70ae67335bc913a3e44008..pull/579887/head))
Merge: [`5798aa79e4d395b79bb1ec32804783ec6fae7c33`](https://github.com/NixOS/nixpkgs/commit/5798aa79e4d395b79bb1ec32804783ec6fae7c33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41011332273/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i95421i50gkipkpwk0kylas58d1wcnp3-gtklock-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/si2c1zxdr5hfmp5nxkb8lw6krpsnwvz5-gtklock-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gtklock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gtklock
