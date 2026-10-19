From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.discloud.discloud: 2.29.14 -> 2.30.0
Date: Mon, 19 Oct 2026 11:52:14 +0000
Message-ID: <575573.c6266557734@nixpkgs.nixlore.dev>
In-Reply-To: <575573@nixpkgs.nixlore.dev>
References: <575573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575573#issuecomment-6266557734
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575573`
Commit: [`d6ae1b24e45946f4dd79f24fb761e58bffd5e755`](https://github.com/NixOS/nixpkgs/commit/d6ae1b24e45946f4dd79f24fb761e58bffd5e755) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6ae1b24e45946f4dd79f24fb761e58bffd5e755..pull/575573/head))
Merge: [`20bd9d1ffd7303e19410ed8723beb64e5641c303`](https://github.com/NixOS/nixpkgs/commit/20bd9d1ffd7303e19410ed8723beb64e5641c303)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39247185984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fad23nwnqrrw1d7kjmvzm681pyghhsc2-vscode-extension-discloud-discloud-2.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vznmq37wqggils9hvzd3d0862fasb9fn-vscode-extension-discloud-discloud-2.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/922pmp2cc5rw4w1xxylswkkl6jlqajyc-vscode-extension-discloud-discloud-2.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.discloud.discloud

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.discloud.discloud

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.discloud.discloud
