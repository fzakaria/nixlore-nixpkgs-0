From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/6]_h2o:_2.3.0-rolling-2026-10-27_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-11-05?=
Date: Wed, 04 Nov 2026 08:08:24 +0000
Message-ID: <580353.c6625904036@nixpkgs.nixlore.dev>
In-Reply-To: <580353@nixpkgs.nixlore.dev>
References: <580353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580353#issuecomment-6625904036
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 580353`
Commit: [`f3a7ebbb2074e2ce7ef57daad847701d91008878`](https://github.com/NixOS/nixpkgs/commit/f3a7ebbb2074e2ce7ef57daad847701d91008878) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3a7ebbb2074e2ce7ef57daad847701d91008878..pull/580353/head))
Merge: [`437433519e36a631d5b839a7b245fda092e67dfa`](https://github.com/NixOS/nixpkgs/commit/437433519e36a631d5b839a7b245fda092e67dfa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41796616237/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/115wff8wr6wsbxfh73mpzl55wh7s17fy-h2o-2.3.0-rolling-2026-11-04-man \
  /nix/store/pyzyfryrl5f82rz5sz2ivz47vqk1yb9w-h2o-2.3.0-rolling-2026-11-04-dev \
  /nix/store/qfb4lj6axh03lj7l9mw1q675za8vgjsr-h2o-2.3.0-rolling-2026-11-04 \
  /nix/store/xj3hq349k11w7kxh45gp33srpr8dnw59-h2o-2.3.0-rolling-2026-11-04-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/chbbjqgwfm80lz8rsp7lzdviwrdj7gpk-h2o-2.3.0-rolling-2026-11-04-dev \
  /nix/store/1b5plfc792882vrjg4266ghbbkbf9ks5-h2o-2.3.0-rolling-2026-11-04 \
  /nix/store/jba0wikdz6a63w6x6p8zklg1w7i1drz1-h2o-2.3.0-rolling-2026-11-04-man \
  /nix/store/i6ds3w0bqjgad2hi34318ylhs9kq83gb-h2o-2.3.0-rolling-2026-11-04-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- h2o

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- h2o
