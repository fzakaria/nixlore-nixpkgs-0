From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xed-editor: 3.9.0 -> 3.9.1
Date: Wed, 11 Nov 2026 10:34:11 +0000
Message-ID: <586526.c6793510821@nixpkgs.nixlore.dev>
In-Reply-To: <586526@nixpkgs.nixlore.dev>
References: <586526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586526#issuecomment-6793510821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586526`
Commit: [`8202f9cbcab7c66fafc297a267079a45a67643bc`](https://github.com/NixOS/nixpkgs/commit/8202f9cbcab7c66fafc297a267079a45a67643bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8202f9cbcab7c66fafc297a267079a45a67643bc..pull/586526/head))
Merge: [`8038352f0849e3b4f9abe83e78029a9471e2746e`](https://github.com/NixOS/nixpkgs/commit/8038352f0849e3b4f9abe83e78029a9471e2746e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43004334321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h2z5kl02bqrjbxwn84qif8rc2a5syxbs-xed-editor-3.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/75804q3z69j9r6i5iklmph07s8gh8wym-xed-editor-3.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xed-editor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xed-editor
