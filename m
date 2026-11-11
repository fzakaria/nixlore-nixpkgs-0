From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vue.volar: 3.3.13 -> 3.3.14
Date: Wed, 11 Nov 2026 14:25:14 +0000
Message-ID: <584560.c6798426343@nixpkgs.nixlore.dev>
In-Reply-To: <584560@nixpkgs.nixlore.dev>
References: <584560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584560#issuecomment-6798426343
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584560`
Commit: [`819ee91950f4e631ca0c7ba61a8f2bcae54f1ee1`](https://github.com/NixOS/nixpkgs/commit/819ee91950f4e631ca0c7ba61a8f2bcae54f1ee1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/819ee91950f4e631ca0c7ba61a8f2bcae54f1ee1..pull/584560/head))
Merge: [`e30720779e50c026c9e01ee46150792e46072e4e`](https://github.com/NixOS/nixpkgs/commit/e30720779e50c026c9e01ee46150792e46072e4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43037432712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/89wfs81hwf2jpgwjw6pcdpg1952cl0p2-vscode-extension-Vue-volar-3.3.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gcbmgi7vxg4bqzizdsn303i64v19zp1-vscode-extension-Vue-volar-3.3.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0avqhkas3k87xpd493sxi3jmrckshpf-vscode-extension-Vue-volar-3.3.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.vue.volar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.vue.volar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.vue.volar
