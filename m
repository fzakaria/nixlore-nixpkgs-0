From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2026-10-27_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-05?=
Date: Thu, 05 Nov 2026 07:24:35 +0000
Message-ID: <580353.c6652273155@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353#issuecomment-6652273155
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 580353`
Commit: [`3464da072a42f2394fe80339d6813629987c873e`](https://github.com/NixOS/nixpkgs/commit/3464da072a42f2394fe80339d6813629987c873e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3464da072a42f2394fe80339d6813629987c873e..pull/580353/head))
Merge: [`1475c5116dbbb793f4451b2f09c7d3617e538f1c`](https://github.com/NixOS/nixpkgs/commit/1475c5116dbbb793f4451b2f09c7d3617e538f1c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41986526630/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpg3v1dn7gp4x4p9jwn1n3rnmb8x22zk-h2o-2.3.0-rolling-2026-11-05-man \
  /nix/store/8jk0s8s3xdyh64xzqflv1nyijkjcgx2z-h2o-2.3.0-rolling-2026-11-05 \
  /nix/store/fqdm88a2x3qniwc91lv5ww454927m8ab-h2o-2.3.0-rolling-2026-11-05-lib \
  /nix/store/qq5s43wrzwxn128dkp8phz7vdc97fi38-h2o-2.3.0-rolling-2026-11-05-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31ndzlv2y8r6cfnrhk1xim72bibdzgrx-h2o-2.3.0-rolling-2026-11-05-dev \
  /nix/store/z745dwznn8n0i8flbhxh8gqcjyzrib06-h2o-2.3.0-rolling-2026-11-05 \
  /nix/store/zb9dkj8bkv8qmzvn98zvz6fl81w0aq30-h2o-2.3.0-rolling-2026-11-05-man \
  /nix/store/ll07bxwqhnqqbcfcazf3c8dqkjmric8s-h2o-2.3.0-rolling-2026-11-05-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
