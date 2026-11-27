From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ltex-plus.vscode-ltex-plus: 15.7.1 -> 16.0.0
Date: Fri, 27 Nov 2026 22:54:55 +0000
Message-ID: <594221.c7229721637@nixpkgs.nixlore.dev>
In-Reply-To: <594221@nixpkgs.nixlore.dev>
References: <594221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594221#issuecomment-7229721637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594221`
Commit: [`3459b15dd6d4bb27f3c5b42e19f9cd23f927d1c9`](https://github.com/NixOS/nixpkgs/commit/3459b15dd6d4bb27f3c5b42e19f9cd23f927d1c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3459b15dd6d4bb27f3c5b42e19f9cd23f927d1c9..pull/594221/head))
Merge: [`d19dc3d07d19fe49b151b1bc98bd661fc6107412`](https://github.com/NixOS/nixpkgs/commit/d19dc3d07d19fe49b151b1bc98bd661fc6107412)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46078436183/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3cvaw0zm109hm41gwlm675i8994paahg-vscode-extension-ltex-plus-vscode-ltex-plus-16.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gq7knxbj5yz829phkb1fln0y2pcvk1sg-vscode-extension-ltex-plus-vscode-ltex-plus-16.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z7ac9p2mvlrg4b0751aplf7a30ag8zs7-vscode-extension-ltex-plus-vscode-ltex-plus-16.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ltex-plus.vscode-ltex-plus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ltex-plus.vscode-ltex-plus

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ltex-plus.vscode-ltex-plus
