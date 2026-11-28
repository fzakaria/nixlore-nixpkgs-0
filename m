From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylelint: 17.16.0 -> 18.1.0
Date: Sat, 28 Nov 2026 03:03:12 +0000
Message-ID: <594399.c7232762663@nixpkgs.nixlore.dev>
In-Reply-To: <594399@nixpkgs.nixlore.dev>
References: <594399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594399#issuecomment-7232762663
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594399`
Commit: [`551ed21201b0ae2f23e9acf927c59c134d355b59`](https://github.com/NixOS/nixpkgs/commit/551ed21201b0ae2f23e9acf927c59c134d355b59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/551ed21201b0ae2f23e9acf927c59c134d355b59..pull/594399/head))
Merge: [`7d9440e1a99a5b65a93a4253f6b262c8c8234d95`](https://github.com/NixOS/nixpkgs/commit/7d9440e1a99a5b65a93a4253f6b262c8c8234d95)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46100364608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p825hij6h7dqhk4rbsrn0mnfrvz5b44s-stylelint-18.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w44pfqs17xzwylgb4p1w29i3p25bb889-stylelint-18.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1pajw1s0gk8gg8435p9iq68pmmnywyi-stylelint-18.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stylelint

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stylelint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stylelint
