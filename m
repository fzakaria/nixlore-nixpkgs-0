From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metapac: 0.9.3 -> 0.9.4
Date: Sun, 12 Apr 2026 04:10:42 +0000
Message-ID: <509132.c4230710412@nixpkgs.nixlore.dev>
In-Reply-To: <509132@nixpkgs.nixlore.dev>
References: <509132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509132#issuecomment-4230710412
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509132`
Commit: [`4ec6cfd6ddb2c85466ab1af621add07eceb674e5`](https://github.com/NixOS/nixpkgs/commit/4ec6cfd6ddb2c85466ab1af621add07eceb674e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ec6cfd6ddb2c85466ab1af621add07eceb674e5..pull/509132/head))
Merge: [`a19abd6295478b1fd5ebf6e75a599f4738ef34da`](https://github.com/NixOS/nixpkgs/commit/a19abd6295478b1fd5ebf6e75a599f4738ef34da)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24298200977

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509132-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xw0h596g53sn370wlw4xacvk9z3p6dv-metapac-0.9.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509132-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c0crfikvkfj2r3jaxd6bj6qyjswlcbi4-metapac-0.9.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509132-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgyh1xm5hh0mx0y6akvmxbxh90rw626j-metapac-0.9.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509132-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q7pdpaz24adnzrnyq7zd3fqz3pjn2mgn-metapac-0.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- metapac

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- metapac

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metapac

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- metapac
