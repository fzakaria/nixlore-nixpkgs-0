From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-strongswan: 1.6.5 -> 1.6.6
Date: Wed, 21 Oct 2026 10:23:40 +0000
Message-ID: <569790.c6313673284@nixpkgs.nixlore.dev>
In-Reply-To: <569790@nixpkgs.nixlore.dev>
References: <569790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569790#issuecomment-6313673284
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569790`
Commit: [`89d2a2abf2db0d781de13dfbbbcb7d33417cbdd1`](https://github.com/NixOS/nixpkgs/commit/89d2a2abf2db0d781de13dfbbbcb7d33417cbdd1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89d2a2abf2db0d781de13dfbbbcb7d33417cbdd1..pull/569790/head))
Merge: [`10355bfe7c6d34629869080c5fc60173b7231316`](https://github.com/NixOS/nixpkgs/commit/10355bfe7c6d34629869080c5fc60173b7231316)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39583624445/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h9ka73awjj1r3wk2fzlwfv2cdkq7si7x-NetworkManager-strongswan-1.6.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yixa95q5bfh7kk536hdqwzg9dl27kpn5-NetworkManager-strongswan-1.6.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- networkmanager-strongswan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- networkmanager-strongswan

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
