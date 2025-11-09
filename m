From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-vault: init at 1.1.4
Date: Sun, 09 Nov 2025 22:07:20 +0000
Message-ID: <460169.c3508880529@nixpkgs.nixlore.dev>
In-Reply-To: <460169@nixpkgs.nixlore.dev>
References: <460169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460169#issuecomment-3508880529
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460169`
Commit: [`df3e8c075f271d61f7bb5758529647977fd2b469`](https://github.com/NixOS/nixpkgs/commit/df3e8c075f271d61f7bb5758529647977fd2b469) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df3e8c075f271d61f7bb5758529647977fd2b469..pull/460169/head))
Merge: [`74f4db6dbf425981e61cbdc1721d8987a4d0d292`](https://github.com/NixOS/nixpkgs/commit/74f4db6dbf425981e61cbdc1721d8987a4d0d292)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19214981400

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460169-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw70brw7qz4fz97b4akhcdbcz03nzsdk-ssh-vault-1.1.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460169-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vw95fr0ynabjzxb0c2dl2wj43q7wgczm-ssh-vault-1.1.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460169-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pgan144wc5cfj3iffybbvfh5ylkarlng-ssh-vault-1.1.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460169-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vc4y4nvyqpka1ddfgkl9nm2iqk8ds95-ssh-vault-1.1.4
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
