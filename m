From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ijhttp: 261.25134.95 -> 263.7307.353
Date: Sat, 28 Nov 2026 02:46:59 +0000
Message-ID: <594413.c7232590475@nixpkgs.nixlore.dev>
In-Reply-To: <594413@nixpkgs.nixlore.dev>
References: <594413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594413#issuecomment-7232590475
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594413`
Commit: [`b7f7b46064f9a96e49398e70287de270e600558e`](https://github.com/NixOS/nixpkgs/commit/b7f7b46064f9a96e49398e70287de270e600558e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7f7b46064f9a96e49398e70287de270e600558e..pull/594413/head))
Merge: [`deecfbc9137e66c3f187d1fff51c0ee80199a2aa`](https://github.com/NixOS/nixpkgs/commit/deecfbc9137e66c3f187d1fff51c0ee80199a2aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46099043675/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r68ijkaj88fz75ssq3wkjl478662lc9z-ijhttp-263.7307.353
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qq052c7cdq3n97yf1pvysnsr5fjgidir-ijhttp-263.7307.353
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y0wshs8zjsscaswy2mjybki7iilm2dx8-ijhttp-263.7307.353
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ijhttp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ijhttp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ijhttp
