From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsongrep: 0.8.1 -> 0.9.0
Date: Sun, 19 Apr 2026 22:52:30 +0000
Message-ID: <511574.c4277008343@nixpkgs.nixlore.dev>
In-Reply-To: <511574@nixpkgs.nixlore.dev>
References: <511574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511574#issuecomment-4277008343
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511574`
Commit: [`eb9391d98ad15947413a457f57ad4754f650b826`](https://github.com/NixOS/nixpkgs/commit/eb9391d98ad15947413a457f57ad4754f650b826) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb9391d98ad15947413a457f57ad4754f650b826..pull/511574/head))
Merge: [`3d4df694ac8fb3aad9359e2aa10ab1ed164c9558`](https://github.com/NixOS/nixpkgs/commit/3d4df694ac8fb3aad9359e2aa10ab1ed164c9558)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/24640939238

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511574-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3kpdfkm2qsbawvp5scbzrgp93w7j4l0c-jsongrep-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511574-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/849zl184qwv2m5ykh29f98bl6r4bdcdc-jsongrep-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511574-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/chvmg166a3wpjrbk5h8skihwrqs6pd5c-jsongrep-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511574-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8fgz6pizmw58ms1y5xpxscy2snml5dk-jsongrep-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jsongrep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jsongrep

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jsongrep

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jsongrep
