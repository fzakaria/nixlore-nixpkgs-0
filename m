From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.2.2 -> 1.2.3
Date: Thu, 19 Mar 2026 19:29:15 +0000
Message-ID: <500982.c4092770139@nixpkgs.nixlore.dev>
In-Reply-To: <500982@nixpkgs.nixlore.dev>
References: <500982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500982#issuecomment-4092770139
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 500982`
Commit: [`662111ba7c905af08b2d108fb7880d445f76e4bf`](https://github.com/NixOS/nixpkgs/commit/662111ba7c905af08b2d108fb7880d445f76e4bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/662111ba7c905af08b2d108fb7880d445f76e4bf..pull/500982/head))
Merge: [`ca4bf737b9d0d722a51459786753d61f447bd803`](https://github.com/NixOS/nixpkgs/commit/ca4bf737b9d0d722a51459786753d61f447bd803)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23312540506

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500982-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7gxj3dqrr6f4q4ffz58w1zdcwfidgw7c-ssh-vault-1.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-500982-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0iv89p6843z1h9gv9yfaf9m2r610jc8a-ssh-vault-1.2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500982-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hanvn0vqb2p2v6lkll0z36c6gs8gq6kq-ssh-vault-1.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-500982-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/083k0smzgn6n5z7d2535syfid1j8lscr-ssh-vault-1.2.3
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
