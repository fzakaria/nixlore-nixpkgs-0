From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.ansible: 26.8.2 -> 26.11.0
Date: Fri, 13 Nov 2026 07:18:24 +0000
Message-ID: <587480.c6846760955@nixpkgs.nixlore.dev>
In-Reply-To: <587480@nixpkgs.nixlore.dev>
References: <587480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587480#issuecomment-6846760955
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587480`
Commit: [`2a8dd83e01b1d7b4297095e0530d3d475674fc10`](https://github.com/NixOS/nixpkgs/commit/2a8dd83e01b1d7b4297095e0530d3d475674fc10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a8dd83e01b1d7b4297095e0530d3d475674fc10..pull/587480/head))
Merge: [`0934761f3cbc199bf9fd5c96b9d96ec5591bfcb2`](https://github.com/NixOS/nixpkgs/commit/0934761f3cbc199bf9fd5c96b9d96ec5591bfcb2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43383788512/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yxqphnlpm338qgaaka34icchnjv938xn-vscode-extension-redhat-ansible-26.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rpvf9skgsa7y13r2ry1gyaf5f265p1fq-vscode-extension-redhat-ansible-26.11.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7m1f4him9rv7jgwysv52prcd0yb8ac1-vscode-extension-redhat-ansible-26.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.redhat.ansible

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.redhat.ansible

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.redhat.ansible
