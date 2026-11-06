From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-maker: 1.7 -> 1.8
Date: Fri, 06 Nov 2026 01:51:43 +0000
Message-ID: <582539.c6674698449@nixpkgs.nixlore.dev>
In-Reply-To: <582539@nixpkgs.nixlore.dev>
References: <582539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582539#issuecomment-6674698449
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582539`
Commit: [`cad3c40d311dcfc4d0bd34a3b821edbcbecbd02a`](https://github.com/NixOS/nixpkgs/commit/cad3c40d311dcfc4d0bd34a3b821edbcbecbd02a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cad3c40d311dcfc4d0bd34a3b821edbcbecbd02a..pull/582539/head))
Merge: [`f26735e547809dcc1ed60079f6614bce5cf5a754`](https://github.com/NixOS/nixpkgs/commit/f26735e547809dcc1ed60079f6614bce5cf5a754)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146332062/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i9lkg3zrjm28m3zbl6hyyh2fazx0fhyj-material-maker-1.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- material-maker

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
