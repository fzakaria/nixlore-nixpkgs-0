From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-windows-ai-studio.windows-ai-studio: 1.6.18 -> 1.6.20
Date: Fri, 13 Nov 2026 07:09:13 +0000
Message-ID: <587492.c6846606449@nixpkgs.nixlore.dev>
In-Reply-To: <587492@nixpkgs.nixlore.dev>
References: <587492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587492#issuecomment-6846606449
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587492`
Commit: [`56bac00f40f727d33803844cb1805ea9610ac622`](https://github.com/NixOS/nixpkgs/commit/56bac00f40f727d33803844cb1805ea9610ac622) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56bac00f40f727d33803844cb1805ea9610ac622..pull/587492/head))
Merge: [`401cabeac0bbcf757498fcc32d4863d64531eb9a`](https://github.com/NixOS/nixpkgs/commit/401cabeac0bbcf757498fcc32d4863d64531eb9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43382673404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qg0a9y6njv3kz4d8vjwv5ybhdzpnf1gq-vscode-extension-ms-windows-ai-studio-windows-ai-studio-1.6.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rimv49z3df36nqyhlsgk5p5a71qsbgd-vscode-extension-ms-windows-ai-studio-windows-ai-studio-1.6.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zsjaybdfq5f0cqnkw5ld9pp0ad1m9nd-vscode-extension-ms-windows-ai-studio-windows-ai-studio-1.6.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-windows-ai-studio.windows-ai-studio

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-windows-ai-studio.windows-ai-studio

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.ms-windows-ai-studio.windows-ai-studio
