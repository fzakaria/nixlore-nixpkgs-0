From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.tuttieee.emacs-mcx: 0.111.3 -> 0.111.5
Date: Mon, 19 Oct 2026 09:42:34 +0000
Message-ID: <575841.c6264299201@nixpkgs.nixlore.dev>
In-Reply-To: <575841@nixpkgs.nixlore.dev>
References: <575841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575841#issuecomment-6264299201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575841`
Commit: [`7f0cabbea532125b42983d5465070e33e102a819`](https://github.com/NixOS/nixpkgs/commit/7f0cabbea532125b42983d5465070e33e102a819) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f0cabbea532125b42983d5465070e33e102a819..pull/575841/head))
Merge: [`fadec899059ac1418e69e898a5c90ea96265ed65`](https://github.com/NixOS/nixpkgs/commit/fadec899059ac1418e69e898a5c90ea96265ed65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39231507789/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5iigk9gwm1k8849bha8mgmbhmsc8kr6-vscode-extension-tuttieee-emacs-mcx-0.111.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/09r07b3gpy5xya3rciwfap12pyiflmx2-vscode-extension-tuttieee-emacs-mcx-0.111.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4d2b1d9fx86r6rwgawd5m5p5jj7wxlqf-vscode-extension-tuttieee-emacs-mcx-0.111.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.tuttieee.emacs-mcx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.tuttieee.emacs-mcx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.tuttieee.emacs-mcx
