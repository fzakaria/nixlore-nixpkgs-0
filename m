From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sql-formatter: 15.9.0 -> 15.10.0
Date: Thu, 26 Nov 2026 02:33:13 +0000
Message-ID: <593102.c7180908894@nixpkgs.nixlore.dev>
In-Reply-To: <593102@nixpkgs.nixlore.dev>
References: <593102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593102#issuecomment-7180908894
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593102`
Commit: [`65f9f51bf031e27d5054343b4789c714f6913e92`](https://github.com/NixOS/nixpkgs/commit/65f9f51bf031e27d5054343b4789c714f6913e92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65f9f51bf031e27d5054343b4789c714f6913e92..pull/593102/head))
Merge: [`d5edbcb95eb34fcd01277e8439ed1e71ceaea220`](https://github.com/NixOS/nixpkgs/commit/d5edbcb95eb34fcd01277e8439ed1e71ceaea220)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45742062888/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53lmbgvwhaw1bx7w7qy81rw8ihppwixy-sql-formatter-15.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y450m6jib40sygzdig4wm4m41n3v2bqw-sql-formatter-15.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6hnybr8d8njgi55ckgqizwmlwh1js02z-sql-formatter-15.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sql-formatter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sql-formatter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sql-formatter
