From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chameleon-cli: 2.2.0-unstable-2026-10-07 -> 2.3.0-unstable-2026-11-11
Date: Fri, 30 Oct 2026 05:46:45 +0000
Message-ID: <579969.c6515956894@nixpkgs.nixlore.dev>
In-Reply-To: <579969@nixpkgs.nixlore.dev>
References: <579969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579969#issuecomment-6515956894
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579969`
Commit: [`c029e1f068ff1ef183ffb6c62c05b2d1f67373c0`](https://github.com/NixOS/nixpkgs/commit/c029e1f068ff1ef183ffb6c62c05b2d1f67373c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c029e1f068ff1ef183ffb6c62c05b2d1f67373c0..pull/579969/head))
Merge: [`83b26baec35f9f9c3104f6cf88f3c2282e1b9571`](https://github.com/NixOS/nixpkgs/commit/83b26baec35f9f9c3104f6cf88f3c2282e1b9571)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010133349/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8dicwcg0zbr09qbw6qnkv51kmani71y-chameleon-cli-2.3.0-unstable-2026-10-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9ap5w43qm6g553csjjd4ph9q5b3mlxl-chameleon-cli-2.3.0-unstable-2026-10-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chameleon-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chameleon-cli
