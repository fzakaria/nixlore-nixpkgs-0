From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metropolis: init at 0.1.3
Date: Fri, 20 Mar 2026 05:59:37 +0000
Message-ID: <501525.c4095815540@nixpkgs.nixlore.dev>
In-Reply-To: <501525@nixpkgs.nixlore.dev>
References: <501525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501525#issuecomment-4095815540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501525`
Commit: [`3bd927a756dc54ebc1464a3b8da64b8c6c290563`](https://github.com/NixOS/nixpkgs/commit/3bd927a756dc54ebc1464a3b8da64b8c6c290563) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bd927a756dc54ebc1464a3b8da64b8c6c290563..pull/501525/head))
Merge: [`c092c8bf0102300b1e511bdbf8ce4d6980d681ff`](https://github.com/NixOS/nixpkgs/commit/c092c8bf0102300b1e511bdbf8ce4d6980d681ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23330885337

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501525-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hc1gaxs1lgvdhgybassk37q6qqxq8nmd-metropolis-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501525-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90lramdq7vq43728wrsmkyqwiia1bndb-metropolis-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501525-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/frm15lx5r15ivf9wzb7vfncsfhfijk5f-metropolis-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501525-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cx2v8yg8br85m4bhpzpj8x9xapx3kazc-metropolis-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metropolis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metropolis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metropolis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metropolis
