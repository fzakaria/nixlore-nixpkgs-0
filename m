From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vscjava.vscode-gradle: 3.18.1 -> 3.19.0
Date: Fri, 27 Nov 2026 05:07:05 +0000
Message-ID: <593657.c7210363165@nixpkgs.nixlore.dev>
In-Reply-To: <593657@nixpkgs.nixlore.dev>
References: <593657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593657#issuecomment-7210363165
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593657`
Commit: [`d7c44cdd2a3d86615d4bd5b3d0c4215508a384f6`](https://github.com/NixOS/nixpkgs/commit/d7c44cdd2a3d86615d4bd5b3d0c4215508a384f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d7c44cdd2a3d86615d4bd5b3d0c4215508a384f6..pull/593657/head))
Merge: [`aab884f090aefaf2ddeadd955b13d4a40b997445`](https://github.com/NixOS/nixpkgs/commit/aab884f090aefaf2ddeadd955b13d4a40b997445)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45942927292/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g8akayvb7wsb0dpw01fpigd6gfijq5dp-vscode-extension-vscjava-vscode-gradle-3.19.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ik7arawjbrx3831gd43b2dmcsflc3zlq-vscode-extension-vscjava-vscode-gradle-3.19.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d5wpjqkw49nrzmjgw5lqbkdbhq88rv3h-vscode-extension-vscjava-vscode-gradle-3.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-gradle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-gradle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.vscjava.vscode-gradle
