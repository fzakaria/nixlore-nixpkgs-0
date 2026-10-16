From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimsort: 1.14.1 -> 1.17.1, add twstagg as maintainer, drop patches for upstream env hooks
Date: Fri, 16 Oct 2026 17:33:14 +0000
Message-ID: <574912.c6221119047@nixpkgs.nixlore.dev>
In-Reply-To: <574912@nixpkgs.nixlore.dev>
References: <574912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574912#issuecomment-6221119047
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574912`
Commit: [`76f6f40aeaa7b63536b9dcfad8f4c7545cdc6852`](https://github.com/NixOS/nixpkgs/commit/76f6f40aeaa7b63536b9dcfad8f4c7545cdc6852) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76f6f40aeaa7b63536b9dcfad8f4c7545cdc6852..pull/574912/head))
Merge: [`5beab1e3b8dd1bb92c0c3abecf5abf655fbcd8d1`](https://github.com/NixOS/nixpkgs/commit/5beab1e3b8dd1bb92c0c3abecf5abf655fbcd8d1)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/38940027587/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/8w0hm9rp2fccagddjfrf0d0h3s61q16c-rimsort-1.16.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
