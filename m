From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.danielsanmedium.dscodegpt: 3.24.77 -> 3.24.79
Date: Sun, 25 Oct 2026 08:56:01 +0000
Message-ID: <578295.c6395648899@nixpkgs.nixlore.dev>
In-Reply-To: <578295@nixpkgs.nixlore.dev>
References: <578295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578295#issuecomment-6395648899
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578295`
Commit: [`34c379996190fc2de644eb6e35138eea9714efea`](https://github.com/NixOS/nixpkgs/commit/34c379996190fc2de644eb6e35138eea9714efea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34c379996190fc2de644eb6e35138eea9714efea..pull/578295/head))
Merge: [`5c331cc81ab519fb766f4ce0e6d7723556c77de1`](https://github.com/NixOS/nixpkgs/commit/5c331cc81ab519fb766f4ce0e6d7723556c77de1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40177814091/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qr8igkajzv3ls71qx4zbxx8wwhn71vkf-vscode-extension-DanielSanMedium-dscodegpt-3.24.79
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sm1n1sgywg1p80q6fwz1j7b3lmm6dq37-vscode-extension-DanielSanMedium-dscodegpt-3.24.79
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yrajic3d7rk6ykmphg9298d1aa3kky1-vscode-extension-DanielSanMedium-dscodegpt-3.24.79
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
