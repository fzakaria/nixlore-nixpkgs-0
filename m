From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envfs: 1.2.0 -> 1.3.0
Date: Fri, 06 Nov 2026 01:06:58 +0000
Message-ID: <583653.c6673856037@nixpkgs.nixlore.dev>
In-Reply-To: <583653@nixpkgs.nixlore.dev>
References: <583653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583653#issuecomment-6673856037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583653`
Commit: [`abd55fd82334744adac31eb0e679716deef7823c`](https://github.com/NixOS/nixpkgs/commit/abd55fd82334744adac31eb0e679716deef7823c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/abd55fd82334744adac31eb0e679716deef7823c..pull/583653/head))
Merge: [`6dc839cc2820026fbfd576409135dc6741877c77`](https://github.com/NixOS/nixpkgs/commit/6dc839cc2820026fbfd576409135dc6741877c77)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141280205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42y6hxm016k3kcny09gdg8ip2sy0zw1a-envfs-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3z562jwl217sfjdyhbnidjlr71y7mb3-envfs-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- envfs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- envfs
