From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk-safe: 26.2.6 -> 26.5.1
Date: Wed, 04 Nov 2026 08:12:54 +0000
Message-ID: <554639.c6625983827@nixpkgs.nixlore.dev>
In-Reply-To: <554639@nixpkgs.nixlore.dev>
References: <554639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554639#issuecomment-6625983827
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 554639`
Commit: [`2c7680527f364e4fd838a15461488dffbb5ce920`](https://github.com/NixOS/nixpkgs/commit/2c7680527f364e4fd838a15461488dffbb5ce920) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c7680527f364e4fd838a15461488dffbb5ce920..pull/554639/head))
Merge: [`a519104564106a6e285fc75645b72fe21c496d73`](https://github.com/NixOS/nixpkgs/commit/a519104564106a6e285fc75645b72fe21c496d73)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797444331/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ak2wyr6nr7sjb8mk9fgs9hf8z0d5dacf-tk-safe-26.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tk-safe

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
