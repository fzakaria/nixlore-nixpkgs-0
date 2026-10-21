From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.reditorsupport.r: 2.8.8 -> 3.2.0
Date: Wed, 21 Oct 2026 07:35:25 +0000
Message-ID: <570539.c6310655182@nixpkgs.nixlore.dev>
In-Reply-To: <570539@nixpkgs.nixlore.dev>
References: <570539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570539#issuecomment-6310655182
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570539`
Commit: [`766a583f938c4deb31bd978056d71757163e187f`](https://github.com/NixOS/nixpkgs/commit/766a583f938c4deb31bd978056d71757163e187f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/766a583f938c4deb31bd978056d71757163e187f..pull/570539/head))
Merge: [`e9e7f1b5bc2114d8e73644ef5499322789471d1f`](https://github.com/NixOS/nixpkgs/commit/e9e7f1b5bc2114d8e73644ef5499322789471d1f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39561755796/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qqkibqfwlmn70ff82lv0jxkraq8jx1h-vscode-extension-reditorsupport-r-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ziq6w7fynyfbk9z3w47bq7yyk8fyylkq-vscode-extension-reditorsupport-r-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xzb343hznz6lfmar0lb516yps23qbvbn-vscode-extension-reditorsupport-r-3.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.reditorsupport.r

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.reditorsupport.r

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.reditorsupport.r
