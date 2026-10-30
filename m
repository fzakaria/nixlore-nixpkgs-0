From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-merge-dev: 2126 -> 2135
Date: Fri, 30 Oct 2026 10:30:42 +0000
Message-ID: <565056.c6520550205@nixpkgs.nixlore.dev>
In-Reply-To: <565056@nixpkgs.nixlore.dev>
References: <565056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565056#issuecomment-6520550205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 565056`
Commit: [`45260bf5aefa2fe89d81988079fe25f7cd4278f1`](https://github.com/NixOS/nixpkgs/commit/45260bf5aefa2fe89d81988079fe25f7cd4278f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45260bf5aefa2fe89d81988079fe25f7cd4278f1..pull/565056/head))
Merge: [`a2ecd6b4a808348e66d45cc3702668d575cbe54f`](https://github.com/NixOS/nixpkgs/commit/a2ecd6b4a808348e66d45cc3702668d575cbe54f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41040983791/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wsv90hj4ks4xw97w1i64z7w1v3hkqagm-sublime-merge-2131
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2mj6znxlnqcq9019yh9di1nmrsi993s-sublime-merge-2131
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sublime-merge-dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sublime-merge-dev
