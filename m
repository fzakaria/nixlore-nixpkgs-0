From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hail: 0.3.0 -> 0.4.0
Date: Thu, 12 Mar 2026 22:55:18 +0000
Message-ID: <499377.c4050793083@nixpkgs.nixlore.dev>
In-Reply-To: <499377@nixpkgs.nixlore.dev>
References: <499377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499377#issuecomment-4050793083
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499377`
Commit: [`b76ae7396fbee50547f1f825544920dbe4a3238c`](https://github.com/NixOS/nixpkgs/commit/b76ae7396fbee50547f1f825544920dbe4a3238c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b76ae7396fbee50547f1f825544920dbe4a3238c..pull/499377/head))
Merge: [`465fafbd2eef3eaed5624b1d3999264fc4d46220`](https://github.com/NixOS/nixpkgs/commit/465fafbd2eef3eaed5624b1d3999264fc4d46220)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23027624399

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499377-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/14w6yana67f8jjzrdc2rjsxlybcxc9q1-hail-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499377-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3jag04jcb0gkv61cc27gffzj1k3mxw2-hail-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hail

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hail

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
