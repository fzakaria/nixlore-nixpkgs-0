From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_h2o:_2.3.0-rolling-2026-10-21_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-10-23?=
Date: Fri, 23 Oct 2026 22:18:43 +0000
Message-ID: <577831.c6375859268@nixpkgs.nixlore.dev>
In-Reply-To: <577831@nixpkgs.nixlore.dev>
References: <577831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577831#issuecomment-6375859268
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577831`
Commit: [`36aaf035f6089fd8862105caa9beeeaffdc6f36e`](https://github.com/NixOS/nixpkgs/commit/36aaf035f6089fd8862105caa9beeeaffdc6f36e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36aaf035f6089fd8862105caa9beeeaffdc6f36e..pull/577831/head))
Merge: [`d3e464fd07b8ec1c562b186b06c48ed7e0377b99`](https://github.com/NixOS/nixpkgs/commit/d3e464fd07b8ec1c562b186b06c48ed7e0377b99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032233465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jrjcpyz1p58lqrqs9ksaf6b7gp7q8r6-h2o-2.3.0-rolling-2026-10-23-man \
  /nix/store/3jq1lkk7qx7bfqbapil46dfsy1dgn5hj-h2o-2.3.0-rolling-2026-10-23 \
  /nix/store/bg5jnlljlxw1smfp6scg1x8j8lahd5pm-h2o-2.3.0-rolling-2026-10-23-lib \
  /nix/store/vrfkdh09h2c2lsh1l79c90nflwbd8xgc-h2o-2.3.0-rolling-2026-10-23-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qdk6dkifqlcn1kzjc2lxy61mrlfyc1x-h2o-2.3.0-rolling-2026-10-23 \
  /nix/store/yjca3qja7f1kd1fwcznsj0a0is33a94p-h2o-2.3.0-rolling-2026-10-23-man \
  /nix/store/nwm0wh75cs7ch47w16nif2xvcjqgv3dx-h2o-2.3.0-rolling-2026-10-23-lib \
  /nix/store/zalkb2v48h085fy1jxip4s88f60w41w0-h2o-2.3.0-rolling-2026-10-23-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- h2o
