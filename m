From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastnetmon-advanced: 2.0.383 -> 2.0.284
Date: Thu, 22 Oct 2026 09:08:03 +0000
Message-ID: <565761.c6337043609@nixpkgs.nixlore.dev>
In-Reply-To: <565761@nixpkgs.nixlore.dev>
References: <565761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565761#issuecomment-6337043609
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 565761`
Commit: [`e6b8f7787d3ff1675a6a6717acac073db2d7958c`](https://github.com/NixOS/nixpkgs/commit/e6b8f7787d3ff1675a6a6717acac073db2d7958c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6b8f7787d3ff1675a6a6717acac073db2d7958c..pull/565761/head))
Merge: [`3866fe19e773c2267a77a49b915e13c88a0bd8e3`](https://github.com/NixOS/nixpkgs/commit/3866fe19e773c2267a77a49b915e13c88a0bd8e3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39752578936/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dky159h95hd4xc99z2gbc2absh4r8bm-fastnetmon-advanced-2.0.384
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fastnetmon-advanced

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
