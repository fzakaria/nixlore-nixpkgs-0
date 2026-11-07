From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.teabyii.ayu: 1.1.12 -> 1.6.0
Date: Sat, 07 Nov 2026 11:18:49 +0000
Message-ID: <569378.c6706135638@nixpkgs.nixlore.dev>
In-Reply-To: <569378@nixpkgs.nixlore.dev>
References: <569378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569378#issuecomment-6706135638
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 569378`
Commit: [`78908ce0755e1974ac62bbbd843ed8ef355ac758`](https://github.com/NixOS/nixpkgs/commit/78908ce0755e1974ac62bbbd843ed8ef355ac758) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78908ce0755e1974ac62bbbd843ed8ef355ac758..pull/569378/head))
Merge: [`8a769d19775ec703ca73fce2c65bc3dcebd7345f`](https://github.com/NixOS/nixpkgs/commit/8a769d19775ec703ca73fce2c65bc3dcebd7345f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42367063467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3kj5vvdmzij207z0n1bp7lwnaj31jz3k-vscode-extension-teabyii-ayu-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/na18phzyklj26z9s9fl56y6lz5x009va-vscode-extension-teabyii-ayu-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wkjlaa5cv618r9xq0n6dnxcmfhfb2cfn-vscode-extension-teabyii-ayu-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.teabyii.ayu
