From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: 1.2.4 -> 1.2.6
Date: Tue, 21 Apr 2026 04:43:05 +0000
Message-ID: <511969.c4285968278@nixpkgs.nixlore.dev>
In-Reply-To: <511969@nixpkgs.nixlore.dev>
References: <511969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511969#issuecomment-4285968278
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511969`
Commit: [`7264c947e57a125bf67de269616d9480d924f4cd`](https://github.com/NixOS/nixpkgs/commit/7264c947e57a125bf67de269616d9480d924f4cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7264c947e57a125bf67de269616d9480d924f4cd..pull/511969/head))
Merge: [`0822248426b4d4a879f229052ef8ad5677d1859a`](https://github.com/NixOS/nixpkgs/commit/0822248426b4d4a879f229052ef8ad5677d1859a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24704055413

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511969-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vncjb0n8m8zsddcrq7ldrx6qnwi0d89g-ssh-vault-1.2.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511969-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8n17j23bz8jbw1fj1ywn0bg9336fj9i-ssh-vault-1.2.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511969-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7dmrm9z1ihcv6nhdav9pp3ws28snysia-ssh-vault-1.2.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511969-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r0j3mzqi437a46m2k398kdqwk4yxv5zm-ssh-vault-1.2.6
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
