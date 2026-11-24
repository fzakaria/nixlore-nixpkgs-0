From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.discloud.discloud: 2.30.0 -> 2.30.1
Date: Tue, 24 Nov 2026 05:01:34 +0000
Message-ID: <592336.c7122553718@nixpkgs.nixlore.dev>
In-Reply-To: <592336@nixpkgs.nixlore.dev>
References: <592336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592336#issuecomment-7122553718
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592336`
Commit: [`3204b9dc791a4a89a58ef5e9b795f51cd7c36fe6`](https://github.com/NixOS/nixpkgs/commit/3204b9dc791a4a89a58ef5e9b795f51cd7c36fe6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3204b9dc791a4a89a58ef5e9b795f51cd7c36fe6..pull/592336/head))
Merge: [`0e646b423c2abce8301dfd13270138e93baad17f`](https://github.com/NixOS/nixpkgs/commit/0e646b423c2abce8301dfd13270138e93baad17f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45329030983/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcf2i3drgbzgd8xyzhwydl28wdyx7vzf-vscode-extension-discloud-discloud-2.30.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pdcdac7yb3cvk97agw44r5ygymy5b07h-vscode-extension-discloud-discloud-2.30.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xslaxc2krfb31mdyqhkzlrqk7yarvzb-vscode-extension-discloud-discloud-2.30.1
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
