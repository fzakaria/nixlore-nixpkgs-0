From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lockbook-desktop: 26.11.5 -> 26.11.12
Date: Sat, 14 Nov 2026 08:03:16 +0000
Message-ID: <587547.c6874254286@nixpkgs.nixlore.dev>
In-Reply-To: <587547@nixpkgs.nixlore.dev>
References: <587547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587547#issuecomment-6874254286
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587547`
Commit: [`b7703c6c25ae2a3e82002b386ab59358b5327cbf`](https://github.com/NixOS/nixpkgs/commit/b7703c6c25ae2a3e82002b386ab59358b5327cbf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7703c6c25ae2a3e82002b386ab59358b5327cbf..pull/587547/head))
Merge: [`75ae389e6a5c786242ae18fd57fd0106608a823b`](https://github.com/NixOS/nixpkgs/commit/75ae389e6a5c786242ae18fd57fd0106608a823b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43572207179/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5hcn90p7sc80c7ra65ldmqni6prshh9y-lockbook-desktop-26.11.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmxxx8yh8k5dcd17zvf1spl6f5fmm288-lockbook-desktop-26.11.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lockbook-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lockbook-desktop
