From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] togo: init at 1.1.0
Date: Fri, 15 Aug 2025 06:50:35 +0000
Message-ID: <433911.c3190786366@nixpkgs.nixlore.dev>
In-Reply-To: <433911@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911#issuecomment-3190786366
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433911`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16984644113

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433911-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dizglx83sy2kjgwi5b6x91hc4x9lgilk-togo-1.0.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433911-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/93r4v92rq8blkslinqn7c2m35rq8xaln-togo-1.0.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433911-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/18vsiq9gdsm4zxrfgw4b7hzi4xb9kqby-togo-1.0.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433911-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rp9pkyk0zb7p0c2lvrrsskgns6qxj5rm-togo-1.0.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- togo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- togo

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- togo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- togo
