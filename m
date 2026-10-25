From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-storage-azcopy: 10.32.8 -> 10.34.0
Date: Sun, 25 Oct 2026 02:42:12 +0000
Message-ID: <576639.c6392576707@nixpkgs.nixlore.dev>
In-Reply-To: <576639@nixpkgs.nixlore.dev>
References: <576639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576639#issuecomment-6392576707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576639`
Commit: [`8babb3e5ce67b5a233f6303914c46d4caf9c0e66`](https://github.com/NixOS/nixpkgs/commit/8babb3e5ce67b5a233f6303914c46d4caf9c0e66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8babb3e5ce67b5a233f6303914c46d4caf9c0e66..pull/576639/head))
Merge: [`931ea5b1ef17f62d60e2941a93bdab8c33761dba`](https://github.com/NixOS/nixpkgs/commit/931ea5b1ef17f62d60e2941a93bdab8c33761dba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40154936247/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrw07bp10hr3rm2l40z1028kxzaaa8bj-azure-storage-azcopy-10.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jlb0wf5gq4bfpj2xpw6v9wn31n4whr2q-azure-storage-azcopy-10.34.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdanh5cbn83dflzs50sl7wys2xsh5h9q-azure-storage-azcopy-10.34.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-storage-azcopy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-storage-azcopy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azure-storage-azcopy
