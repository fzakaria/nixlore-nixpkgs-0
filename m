From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk-workspace-cli: 1.0.68 -> 1.0.69
Date: Thu, 26 Nov 2026 01:25:06 +0000
Message-ID: <593340.c7179752583@nixpkgs.nixlore.dev>
In-Reply-To: <593340@nixpkgs.nixlore.dev>
References: <593340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593340#issuecomment-7179752583
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593340`
Commit: [`7213ac78585b913901ffcd46270865992f483b39`](https://github.com/NixOS/nixpkgs/commit/7213ac78585b913901ffcd46270865992f483b39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7213ac78585b913901ffcd46270865992f483b39..pull/593340/head))
Merge: [`20785740e74025fed76112b2a5f8e7c88b773a92`](https://github.com/NixOS/nixpkgs/commit/20785740e74025fed76112b2a5f8e7c88b773a92)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734533467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcym1mmvdzpw7qcwvmiz3nbgppidyc2x-dingtalk-workspace-cli-1.0.69
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1w1p248n9in5xxq68k95ysn3q1wbrj7r-dingtalk-workspace-cli-1.0.69
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wyprp2an6q7r5k3fvc2c3dbj4q2qn5ps-dingtalk-workspace-cli-1.0.69
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dingtalk-workspace-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dingtalk-workspace-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dingtalk-workspace-cli
