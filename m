From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.azdavis.millet: 0.15.2 -> 0.15.3
Date: Fri, 30 Oct 2026 11:13:55 +0000
Message-ID: <579121.c6521298567@nixpkgs.nixlore.dev>
In-Reply-To: <579121@nixpkgs.nixlore.dev>
References: <579121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579121#issuecomment-6521298567
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579121`
Commit: [`d562012d3c36e6d9517f837916bfc91f16f265f6`](https://github.com/NixOS/nixpkgs/commit/d562012d3c36e6d9517f837916bfc91f16f265f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d562012d3c36e6d9517f837916bfc91f16f265f6..pull/579121/head))
Merge: [`7a7af4dba79f69a17f8ed99f389b9b838fc06410`](https://github.com/NixOS/nixpkgs/commit/7a7af4dba79f69a17f8ed99f389b9b838fc06410)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41042209242/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wwkmrirxmjifyx6sx77ky9y7rq6y8fa0-vscode-extension-azdavis-Millet-0.15.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fshs17hbrcdqr8yh3xx266i148v99x8j-vscode-extension-azdavis-Millet-0.15.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sqcp6qiih99lc1za904vx9v8nhz2l5wk-vscode-extension-azdavis-Millet-0.15.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.azdavis.millet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.azdavis.millet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.azdavis.millet
