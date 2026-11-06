From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 6.6.2.0 -> 6.7.0.3
Date: Fri, 06 Nov 2026 01:18:56 +0000
Message-ID: <583699.c6674040451@nixpkgs.nixlore.dev>
In-Reply-To: <583699@nixpkgs.nixlore.dev>
References: <583699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583699#issuecomment-6674040451
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583699`
Commit: [`fb5b3520e84657191ee6230dd5012f88120ea3fb`](https://github.com/NixOS/nixpkgs/commit/fb5b3520e84657191ee6230dd5012f88120ea3fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb5b3520e84657191ee6230dd5012f88120ea3fb..pull/583699/head))
Merge: [`c30c217ee40cfba35cf621267a7e3d770c775ae1`](https://github.com/NixOS/nixpkgs/commit/c30c217ee40cfba35cf621267a7e3d770c775ae1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140814193/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yghl2c608izmkf5hxrj4b6ynsgfs5m3-megasync-6.7.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- megasync

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
