From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miro: init at 0.6.2
Date: Mon, 20 Oct 2025 06:20:32 +0000
Message-ID: <452790.c3420719076@nixpkgs.nixlore.dev>
In-Reply-To: <452790@nixpkgs.nixlore.dev>
References: <452790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452790#issuecomment-3420719076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452790`
Commit: [`740d34712a8046387b0b0dc7bbb57b38d466b4b4`](https://github.com/NixOS/nixpkgs/commit/740d34712a8046387b0b0dc7bbb57b38d466b4b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/740d34712a8046387b0b0dc7bbb57b38d466b4b4..pull/452790/head))
Merge: [`210324c6ebbf34e5c5ac5b7c8fe362146c1c74e6`](https://github.com/NixOS/nixpkgs/commit/210324c6ebbf34e5c5ac5b7c8fe362146c1c74e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18643626393

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452790-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/prmd4m8rach4hkj85a8h14d1i0nir42q-miro-0.6.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452790-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7c9lpy2hxrz7jixflhavzgcjkmx6gk5-miro-0.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- miro

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
