From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxx-rebirth: 0.60.0-beta2-unstable-2025-05-24 -> 0.60.0-beta2-unstable-2026-08-23
Date: Fri, 30 Oct 2026 19:48:22 +0000
Message-ID: <460414.c6532102421@nixpkgs.nixlore.dev>
In-Reply-To: <460414@nixpkgs.nixlore.dev>
References: <460414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460414#issuecomment-6532102421
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 460414`
Commit: [`c225040a3aeea8f88e32eee64084cb4cff54fcff`](https://github.com/NixOS/nixpkgs/commit/c225040a3aeea8f88e32eee64084cb4cff54fcff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c225040a3aeea8f88e32eee64084cb4cff54fcff..pull/460414/head))
Merge: [`98124d75aa7ecd8252950fb66a873725ba3fb154`](https://github.com/NixOS/nixpkgs/commit/98124d75aa7ecd8252950fb66a873725ba3fb154)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41116799391/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jiy3490yicwxwslps2nd19p6pg9qf55x-dxx-rebirth-0.60.0-beta2-unstable-2026-08-23
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wr9jcymzm25q5mvxl30zn7ch229ba4fb-dxx-rebirth-0.60.0-beta2-unstable-2026-08-23
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dxx-rebirth

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dxx-rebirth
