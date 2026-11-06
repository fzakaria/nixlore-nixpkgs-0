From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.local_openai: 1.13.0 -> 1.15.0
Date: Fri, 06 Nov 2026 00:59:57 +0000
Message-ID: <583793.c6673746577@nixpkgs.nixlore.dev>
In-Reply-To: <583793@nixpkgs.nixlore.dev>
References: <583793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583793#issuecomment-6673746577
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583793`
Commit: [`c16ce1df2a4a436e0074dfcbee38bef8b041d664`](https://github.com/NixOS/nixpkgs/commit/c16ce1df2a4a436e0074dfcbee38bef8b041d664) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c16ce1df2a4a436e0074dfcbee38bef8b041d664..pull/583793/head))
Merge: [`aae1da15ea9db45f870489b9017c90eec865c0f3`](https://github.com/NixOS/nixpkgs/commit/aae1da15ea9db45f870489b9017c90eec865c0f3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42140510307/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/93zhk9k5brhniwxas5fpbyamxx48vcad-python3.14-skye-harris-local_openai-1.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nw3d6x3m2arsrp6sz9xsh7binarn3599-python3.14-skye-harris-local_openai-1.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.local_openai

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.local_openai
