From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readsb: 3.16.21 -> 3.16.22
Date: Mon, 30 Nov 2026 13:21:17 +0000
Message-ID: <595554.c7279723176@nixpkgs.nixlore.dev>
In-Reply-To: <595554@nixpkgs.nixlore.dev>
References: <595554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595554#issuecomment-7279723176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595554`
Commit: [`cc3a454198f7ffd0525fd71c004e188afcbbe90a`](https://github.com/NixOS/nixpkgs/commit/cc3a454198f7ffd0525fd71c004e188afcbbe90a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc3a454198f7ffd0525fd71c004e188afcbbe90a..pull/595554/head))
Merge: [`b971f4c1491e84bd10f2af3a5cfdbe77262b6d9a`](https://github.com/NixOS/nixpkgs/commit/b971f4c1491e84bd10f2af3a5cfdbe77262b6d9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46427172029/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vj8afl56k430nmc0y57yvjah5qxll6q-readsb-3.16.22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n4vm5xn54g53xik2sglr90djl9z1b0l1-readsb-3.16.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- readsb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- readsb
