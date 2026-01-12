From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.2.0 -> 1.2.1
Date: Mon, 12 Jan 2026 09:47:39 +0000
Message-ID: <479097.c3737684097@nixpkgs.nixlore.dev>
In-Reply-To: <479097@nixpkgs.nixlore.dev>
References: <479097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479097#issuecomment-3737684097
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479097`
Commit: [`6d68edb21038843864e233344abdce000587d77b`](https://github.com/NixOS/nixpkgs/commit/6d68edb21038843864e233344abdce000587d77b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6d68edb21038843864e233344abdce000587d77b..pull/479097/head))
Merge: [`141e1ab1f09b0a102fb5c2381aa9043f798912b9`](https://github.com/NixOS/nixpkgs/commit/141e1ab1f09b0a102fb5c2381aa9043f798912b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20914165078

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479097-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ib2xss3f81r239a9mv17mfpz0dzf7vp-ssh-vault-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479097-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/450dr5cvmq00v98fjn4lsg6y5kags1xb-ssh-vault-1.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479097-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1n8jmpl0vv6wz2lvj6m7vrp8wb9q7zc8-ssh-vault-1.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479097-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2a4vk3nz2w8lkfhcz5lvrsv0i05dbrbm-ssh-vault-1.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ssh-vault

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ssh-vault

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ssh-vault
