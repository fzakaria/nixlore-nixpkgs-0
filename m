From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.graphql.vscode-graphql: 0.13.4 -> 2.0.0
Date: Sat, 07 Nov 2026 08:41:49 +0000
Message-ID: <584123.c6704618790@nixpkgs.nixlore.dev>
In-Reply-To: <584123@nixpkgs.nixlore.dev>
References: <584123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584123#issuecomment-6704618790
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107084149.U5aTyJHPd5TRLe-3t_rtRrTY6mRJuDx2_hUFZ7aw5IQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584123`
Commit: [`ccb68416b199efa4eb286c17c2cbccb66a724e12`](https://github.com/NixOS/nixpkgs/commit/ccb68416b199efa4eb286c17c2cbccb66a724e12) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccb68416b199efa4eb286c17c2cbccb66a724e12..pull/584123/head))
Merge: [`b40e6e101d9f18b9bb3929478230c2d1abd7c448`](https://github.com/NixOS/nixpkgs/commit/b40e6e101d9f18b9bb3929478230c2d1abd7c448)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42356031196/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b44hcvls5719fm80g0xghlcyh44czlq8-vscode-extension-GraphQL-vscode-graphql-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx26wkv0k97bdflchpw9kw2ncya0p92s-vscode-extension-GraphQL-vscode-graphql-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q1vir4gb7awkzrsm0smpa8ar3yl3b6kk-vscode-extension-GraphQL-vscode-graphql-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.graphql.vscode-graphql

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.graphql.vscode-graphql

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.graphql.vscode-graphql
