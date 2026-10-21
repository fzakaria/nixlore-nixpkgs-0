From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_h2o:_2.3.0-rolling-2026-09-10_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-10-21?=
Date: Wed, 21 Oct 2026 03:48:14 +0000
Message-ID: <570963.c6307555446@nixpkgs.nixlore.dev>
In-Reply-To: <570963@nixpkgs.nixlore.dev>
References: <570963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570963#issuecomment-6307555446
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570963`
Commit: [`41f5e3a5771068b5e95f366b577ffa1e5951331d`](https://github.com/NixOS/nixpkgs/commit/41f5e3a5771068b5e95f366b577ffa1e5951331d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41f5e3a5771068b5e95f366b577ffa1e5951331d..pull/570963/head))
Merge: [`06f4cf1a539db0aeebe09fba60b0bb5c9039c5bb`](https://github.com/NixOS/nixpkgs/commit/06f4cf1a539db0aeebe09fba60b0bb5c9039c5bb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39540147144/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgkmqa2cwn23svz9i64nsxd1jv9hfhhc-h2o-2.3.0-rolling-2026-10-21-lib \
  /nix/store/4xlap37sk6ayvgkrwjayd62p21zy5bcl-h2o-2.3.0-rolling-2026-10-21-dev \
  /nix/store/1ffcpp6mrzmq25ng71jx5clkbq87203w-h2o-2.3.0-rolling-2026-10-21 \
  /nix/store/rsjmjf748xqz8s4gjy7addhbdpzc2w2p-h2o-2.3.0-rolling-2026-10-21-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gb2ciykjjzf5cdi8m9a5n3642kd952ma-h2o-2.3.0-rolling-2026-10-21-dev \
  /nix/store/kyg4qhxsiynhbm8ajzz8xml5pl2kbc77-h2o-2.3.0-rolling-2026-10-21 \
  /nix/store/8mdzmn8whrhb5lcdq719kr07q40d7h7l-h2o-2.3.0-rolling-2026-10-21-lib \
  /nix/store/68is4mgn1nlvrgyl2ld5kcv3grp3z029-h2o-2.3.0-rolling-2026-10-21-man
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
