From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.hashicorp.terraform: 2.40.0 -> 2.40.1
Date: Wed, 11 Nov 2026 14:01:58 +0000
Message-ID: <584814.c6797878045@nixpkgs.nixlore.dev>
In-Reply-To: <584814@nixpkgs.nixlore.dev>
References: <584814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584814#issuecomment-6797878045
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584814`
Commit: [`daecbbe81b034835bac2af333b5e8bbc71658ef8`](https://github.com/NixOS/nixpkgs/commit/daecbbe81b034835bac2af333b5e8bbc71658ef8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daecbbe81b034835bac2af333b5e8bbc71658ef8..pull/584814/head))
Merge: [`ba80836d00ae51d1ec1bd59a26069fee5824dca5`](https://github.com/NixOS/nixpkgs/commit/ba80836d00ae51d1ec1bd59a26069fee5824dca5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43033741099/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfal6xhq3jr5lyaqxn1jb82rb1l1dvvj-vscode-extension-hashicorp-terraform-2.40.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsgrazhd2agvas7aps0w8yw8zlvap6r5-vscode-extension-hashicorp-terraform-2.40.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/81sb92xgygqaylfl9wfx2bzzn206nfkv-vscode-extension-hashicorp-terraform-2.40.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.hashicorp.terraform

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.hashicorp.terraform

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.hashicorp.terraform
