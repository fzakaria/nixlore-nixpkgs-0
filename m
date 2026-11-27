From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ecmel.vscode-html-css: 2.0.14 -> 2.1.0
Date: Fri, 27 Nov 2026 04:17:21 +0000
Message-ID: <593829.c7209677032@nixpkgs.nixlore.dev>
In-Reply-To: <593829@nixpkgs.nixlore.dev>
References: <593829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593829#issuecomment-7209677032
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593829`
Commit: [`02e1177cadccdc4f7cb14ff972a681d183fa19b4`](https://github.com/NixOS/nixpkgs/commit/02e1177cadccdc4f7cb14ff972a681d183fa19b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02e1177cadccdc4f7cb14ff972a681d183fa19b4..pull/593829/head))
Merge: [`6dfdb0ca94aefa0a8ad05f4b81de9fd59a0425fe`](https://github.com/NixOS/nixpkgs/commit/6dfdb0ca94aefa0a8ad05f4b81de9fd59a0425fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45938400862/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vabx2sbqsz0pzmrrvnyyrih4x2qsin6-vscode-extension-ecmel-vscode-html-css-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80qsrp8pg9wc3qj2wk66k0gnwd9ky8cd-vscode-extension-ecmel-vscode-html-css-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vf6187z128ylixa2xmy5622qv04965ji-vscode-extension-ecmel-vscode-html-css-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ecmel.vscode-html-css

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ecmel.vscode-html-css

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ecmel.vscode-html-css
