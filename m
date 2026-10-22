From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ta-lib: 0.7.1 -> 0.8.4
Date: Thu, 22 Oct 2026 18:12:04 +0000
Message-ID: <562758.c6347877321@nixpkgs.nixlore.dev>
In-Reply-To: <562758@nixpkgs.nixlore.dev>
References: <562758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562758#issuecomment-6347877321
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022181204.Rkvuy76mCG6ziqxeuYQVfkS3py6JSp2Y2H-izUOuBDc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562758`
Commit: [`f92c24ed6fc515590b5a8021efa337cfca230ee1`](https://github.com/NixOS/nixpkgs/commit/f92c24ed6fc515590b5a8021efa337cfca230ee1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f92c24ed6fc515590b5a8021efa337cfca230ee1..pull/562758/head))
Merge: [`5ca88c22467f270ed8bb05de4cc3fff564424119`](https://github.com/NixOS/nixpkgs/commit/5ca88c22467f270ed8bb05de4cc3fff564424119)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39828627575/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v8hakrp3b5xgydzm77d9mxnzr6hagx4r-ta-lib-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yc5yr343gp2iq6cwy2rj1x0624wvzl5j-ta-lib-0.8.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ta-lib

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ta-lib

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
