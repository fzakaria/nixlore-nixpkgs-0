From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kftray: 0.35.2 -> 0.36.0
Date: Fri, 27 Nov 2026 04:08:52 +0000
Message-ID: <593949.c7209558429@nixpkgs.nixlore.dev>
In-Reply-To: <593949@nixpkgs.nixlore.dev>
References: <593949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593949#issuecomment-7209558429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593949`
Commit: [`41645d98390b9acd3474f5ae1eb1a634b0afbc8c`](https://github.com/NixOS/nixpkgs/commit/41645d98390b9acd3474f5ae1eb1a634b0afbc8c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41645d98390b9acd3474f5ae1eb1a634b0afbc8c..pull/593949/head))
Merge: [`da9c5e05e7e1f07024f7c099232ee1a864b98ffb`](https://github.com/NixOS/nixpkgs/commit/da9c5e05e7e1f07024f7c099232ee1a864b98ffb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935192601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sqiwl3iqpkcgxkfqpln7x29mgbwzicni-kftray-0.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4jc9jl08z3002lb2qf6aqbbdwxq6bkr8-kftray-0.36.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kftray

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kftray
