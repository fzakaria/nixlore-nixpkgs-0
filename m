From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jdinhlife.gruvbox: 1.29.1 -> 1.29.2
Date: Sat, 07 Nov 2026 09:12:09 +0000
Message-ID: <583906.c6704909454@nixpkgs.nixlore.dev>
In-Reply-To: <583906@nixpkgs.nixlore.dev>
References: <583906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583906#issuecomment-6704909454
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583906`
Commit: [`ac26aa255f9fc0abde3eeadcb0f7b79ded330f34`](https://github.com/NixOS/nixpkgs/commit/ac26aa255f9fc0abde3eeadcb0f7b79ded330f34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac26aa255f9fc0abde3eeadcb0f7b79ded330f34..pull/583906/head))
Merge: [`92cb8a4f8127dff0e384e8bda3737b9e58ba4ffb`](https://github.com/NixOS/nixpkgs/commit/92cb8a4f8127dff0e384e8bda3737b9e58ba4ffb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357962847/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znhpkdmhabmaax4z1jrjjsx3dr7s472q-vscode-extension-jdinhlife-gruvbox-1.29.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jqf49g54v47fr0knk8idj46r18an2vc9-vscode-extension-jdinhlife-gruvbox-1.29.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5gx052hm0vdqqz5paycc3ydmdjsg8syh-vscode-extension-jdinhlife-gruvbox-1.29.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.jdinhlife.gruvbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.jdinhlife.gruvbox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.jdinhlife.gruvbox
