From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashmq: 1.27.3 -> 1.27.4
Date: Tue, 24 Nov 2026 04:24:33 +0000
Message-ID: <592349.c7121991454@nixpkgs.nixlore.dev>
In-Reply-To: <592349@nixpkgs.nixlore.dev>
References: <592349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592349#issuecomment-7121991454
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592349`
Commit: [`82efb5efbb5b50c21db7650c7eee177499b8ec4d`](https://github.com/NixOS/nixpkgs/commit/82efb5efbb5b50c21db7650c7eee177499b8ec4d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82efb5efbb5b50c21db7650c7eee177499b8ec4d..pull/592349/head))
Merge: [`bad4be719c06a8ecf27294c09b9a9b17c36f2d25`](https://github.com/NixOS/nixpkgs/commit/bad4be719c06a8ecf27294c09b9a9b17c36f2d25)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325789715/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bxdj80p7skqlddjc32p07w5bs5b2l1h6-flashmq-1.27.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbasw3amgf0ml43lmd3n2hhxinppmz1d-flashmq-1.27.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flashmq

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flashmq
