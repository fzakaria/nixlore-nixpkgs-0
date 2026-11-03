From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.charliermarsh.ruff: 2026.88.0 -> 2026.92.0
Date: Tue, 03 Nov 2026 09:15:55 +0000
Message-ID: <581544.c6599764551@nixpkgs.nixlore.dev>
In-Reply-To: <581544@nixpkgs.nixlore.dev>
References: <581544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581544#issuecomment-6599764551
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581544`
Commit: [`cb8ba758bfa4d8bfd8449b6d092a1575418212ba`](https://github.com/NixOS/nixpkgs/commit/cb8ba758bfa4d8bfd8449b6d092a1575418212ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb8ba758bfa4d8bfd8449b6d092a1575418212ba..pull/581544/head))
Merge: [`6f3575fe1a0776d65eea43eec49ccd7c1c40bdf3`](https://github.com/NixOS/nixpkgs/commit/6f3575fe1a0776d65eea43eec49ccd7c1c40bdf3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41607958483/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqiqlkmi59r6zdm68s7f8s493qxl8fz0-vscode-extension-charliermarsh-ruff-2026.92.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/39iwwmzmqzifzjqka1nzannndqb2dq2q-vscode-extension-charliermarsh-ruff-2026.92.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ybbzy2sxwanllkz69inplayzd1fks6gh-vscode-extension-charliermarsh-ruff-2026.92.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.charliermarsh.ruff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.charliermarsh.ruff

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.charliermarsh.ruff
