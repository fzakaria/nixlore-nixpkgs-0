From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Fri, 15 Aug 2025 07:46:07 +0000
Message-ID: <433781.c3190865501@nixpkgs.nixlore.dev>
In-Reply-To: <433781@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#issuecomment-3190865501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433781`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/16985479608

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433781-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ga9a3qqg32rf2jdfr1v7kzik6d0cylsd-jspecify-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433781-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/94pcnx401zbp5117a740r51lj205rjkq-jspecify-1.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433781-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqhnzqajs133scb6d86qnbrw68grc3r4-jspecify-1.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433781-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xpnza2pbk6039vy047dxp3r2jsdnh7g-jspecify-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jspecify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jspecify

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jspecify

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jspecify
