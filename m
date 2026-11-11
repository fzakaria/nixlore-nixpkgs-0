From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 27.0.3-58680 -> 27.1.0-58756
Date: Wed, 11 Nov 2026 11:14:16 +0000
Message-ID: <585610.c6794316934@nixpkgs.nixlore.dev>
In-Reply-To: <585610@nixpkgs.nixlore.dev>
References: <585610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585610#issuecomment-6794316934
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585610`
Commit: [`c0d96b9691bb548a5905d5e17e5e97386fc2ccc8`](https://github.com/NixOS/nixpkgs/commit/c0d96b9691bb548a5905d5e17e5e97386fc2ccc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0d96b9691bb548a5905d5e17e5e97386fc2ccc8..pull/585610/head))
Merge: [`e4b340b2fdf7e8402675d608e0627ba68db7793c`](https://github.com/NixOS/nixpkgs/commit/e4b340b2fdf7e8402675d608e0627ba68db7793c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009948898/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xglh283c2sxy1436vm91z1hx2kiik6mi-prl-tools-27.1.0-58756
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxh05gw1dizdm9q1gaxyh7wxdx463v8m-prl-tools-27.1.0-58756
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prl-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prl-tools
