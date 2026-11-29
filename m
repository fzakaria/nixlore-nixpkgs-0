From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.danielsanmedium.dscodegpt: 3.24.81 -> 3.24.87
Date: Sun, 29 Nov 2026 00:05:10 +0000
Message-ID: <594753.c7247864537@nixpkgs.nixlore.dev>
In-Reply-To: <594753@nixpkgs.nixlore.dev>
References: <594753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594753#issuecomment-7247864537
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594753`
Commit: [`d81ef85a391eaa2e34d88da977567c6318501eef`](https://github.com/NixOS/nixpkgs/commit/d81ef85a391eaa2e34d88da977567c6318501eef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d81ef85a391eaa2e34d88da977567c6318501eef..pull/594753/head))
Merge: [`42d3026f966207fce7fb955cf425e05e27f0ba43`](https://github.com/NixOS/nixpkgs/commit/42d3026f966207fce7fb955cf425e05e27f0ba43)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46204051411/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d04482avgn0czf07y3cvbnbrd6f6c6ww-vscode-extension-DanielSanMedium-dscodegpt-3.24.87
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hcihf918y0v2b2bl65zf30sy40ry1x2n-vscode-extension-DanielSanMedium-dscodegpt-3.24.87
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7n2da8s3h681pzw5g1m95d7yvbqgaxf-vscode-extension-DanielSanMedium-dscodegpt-3.24.87
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.danielsanmedium.dscodegpt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.danielsanmedium.dscodegpt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.danielsanmedium.dscodegpt
