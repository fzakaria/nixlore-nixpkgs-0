From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.davidanson.vscode-markdownlint: 0.62.1 -> 0.63.1
Date: Fri, 27 Nov 2026 05:41:22 +0000
Message-ID: <593438.c7210853426@nixpkgs.nixlore.dev>
In-Reply-To: <593438@nixpkgs.nixlore.dev>
References: <593438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593438#issuecomment-7210853426
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593438`
Commit: [`4bd8c35798484be66c0282acb6a50bc95c507d5e`](https://github.com/NixOS/nixpkgs/commit/4bd8c35798484be66c0282acb6a50bc95c507d5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bd8c35798484be66c0282acb6a50bc95c507d5e..pull/593438/head))
Merge: [`969dd43ade60a6a16e402b554dad5b16cf7af606`](https://github.com/NixOS/nixpkgs/commit/969dd43ade60a6a16e402b554dad5b16cf7af606)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45946839799/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/25sbf1qfbnkkbwsspb99q9akzyjy6dlc-vscode-extension-DavidAnson-vscode-markdownlint-0.63.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r8kj02jd2bb79vcpwjparaww2m73j1f5-vscode-extension-DavidAnson-vscode-markdownlint-0.63.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gckvcxz0vxl8p9jnkl365vwzqq7zzwcj-vscode-extension-DavidAnson-vscode-markdownlint-0.63.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.davidanson.vscode-markdownlint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.davidanson.vscode-markdownlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.davidanson.vscode-markdownlint
