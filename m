From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhai-lsp: init at 0-unstable-2022-10-25
Date: Sun, 17 Aug 2025 00:24:15 +0000
Message-ID: <434339.c3193997789@nixpkgs.nixlore.dev>
In-Reply-To: <434339@nixpkgs.nixlore.dev>
References: <434339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434339#issuecomment-3193997789
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434339`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17014400811

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434339-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y84mrnvz1nlqzldxgn6brld6p3k1znca-rhai-lsp-0-unstable-2022-10-25
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434339-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pv64hnbk6z8q02i9wjm2i89fq8dd8qy4-rhai-lsp-0-unstable-2022-10-25
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434339-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0vx78ysp6z1lwk7y9bckzaajbf18v47a-rhai-lsp-0-unstable-2022-10-25
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434339-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cav4gjx9dk45a4n369lgxvpcspvlaz2h-rhai-lsp-0-unstable-2022-10-25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rhai-lsp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rhai-lsp

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rhai-lsp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rhai-lsp
