From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2026.4.0 -> 2026.10.0
Date: Thu, 22 Oct 2026 06:13:46 +0000
Message-ID: <572257.c6334110530@nixpkgs.nixlore.dev>
In-Reply-To: <572257@nixpkgs.nixlore.dev>
References: <572257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572257#issuecomment-6334110530
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572257`
Commit: [`34f88263784d57770fd40f857b6f064a85cac456`](https://github.com/NixOS/nixpkgs/commit/34f88263784d57770fd40f857b6f064a85cac456) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34f88263784d57770fd40f857b6f064a85cac456..pull/572257/head))
Merge: [`d1639a6948a976fcab257bb0681cbad68bc9c298`](https://github.com/NixOS/nixpkgs/commit/d1639a6948a976fcab257bb0681cbad68bc9c298)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39476265728/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wm9f8cnv2pg4yrmmx094mq3av5c5625s-vscode-extension-ms-python-python-2026.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0rwvc6hkja8bh4j5bby19r5s5b2yh8i-vscode-extension-ms-python-python-2026.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8k1sgdsv375ls14xbf2qsf0f94gglx6v-vscode-extension-ms-python-python-2026.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.python

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.python

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-python.python
