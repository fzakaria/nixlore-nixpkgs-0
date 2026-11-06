From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.43-unstable-2026-10-23 -> 0.0.43-unstable-2026-11-15
Date: Fri, 06 Nov 2026 01:56:29 +0000
Message-ID: <583094.c6674768201@nixpkgs.nixlore.dev>
In-Reply-To: <583094@nixpkgs.nixlore.dev>
References: <583094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583094#issuecomment-6674768201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583094`
Commit: [`fd373cde29e2212f59dd6c6910c0b9ed56c56465`](https://github.com/NixOS/nixpkgs/commit/fd373cde29e2212f59dd6c6910c0b9ed56c56465) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd373cde29e2212f59dd6c6910c0b9ed56c56465..pull/583094/head))
Merge: [`f5bce3629607b1ddb914dfcb7eee94fae074dc75`](https://github.com/NixOS/nixpkgs/commit/f5bce3629607b1ddb914dfcb7eee94fae074dc75)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42143868465/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qxq0cqwb7zgfd2qpzvcjdvgvnc5v9c6-rpcs3-0.0.43-unstable-2026-11-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ks4ggvar3lws3ak7bfs0picglcjn119-rpcs3-0.0.43-unstable-2026-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rpcs3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rpcs3
