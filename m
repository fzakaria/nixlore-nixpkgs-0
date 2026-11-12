From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc_cli: 1.85.1 -> 1.85.2
Date: Thu, 12 Nov 2026 15:35:39 +0000
Message-ID: <587137.c6828057034@nixpkgs.nixlore.dev>
In-Reply-To: <587137@nixpkgs.nixlore.dev>
References: <587137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587137#issuecomment-6828057034
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587137`
Commit: [`2676e8b2ab68398bc444032766a0e0abac7c213b`](https://github.com/NixOS/nixpkgs/commit/2676e8b2ab68398bc444032766a0e0abac7c213b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2676e8b2ab68398bc444032766a0e0abac7c213b..pull/587137/head))
Merge: [`260caa13db0c87980cc47b025ecf4c22ca7e725d`](https://github.com/NixOS/nixpkgs/commit/260caa13db0c87980cc47b025ecf4c22ca7e725d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43242566707/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xr5pw397bn46v6x9wh8apgd27gmf6p1g-grpc_cli-1.85.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/15fyxqvqz3jkc2djxrfa41kj34jbg0kj-grpc_cli-1.85.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- grpc_cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- grpc_cli
