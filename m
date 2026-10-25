From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktls-utils: 1.3.0 -> 1.5.0
Date: Sun, 25 Oct 2026 05:51:15 +0000
Message-ID: <514781.c6394099595@nixpkgs.nixlore.dev>
In-Reply-To: <514781@nixpkgs.nixlore.dev>
References: <514781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514781#issuecomment-6394099595
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 514781`
Commit: [`381b053cd1991db998657d78846af09816c6e559`](https://github.com/NixOS/nixpkgs/commit/381b053cd1991db998657d78846af09816c6e559) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/381b053cd1991db998657d78846af09816c6e559..pull/514781/head))
Merge: [`a4f4b490260dd999da3117d012cc5597b9560b19`](https://github.com/NixOS/nixpkgs/commit/a4f4b490260dd999da3117d012cc5597b9560b19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40166874881/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ki7208k85j7b2hxfvj1qg5r7bpll7qh4-ktls-utils-1.5.0-man \
  /nix/store/5cs8pvn38avknnqfpwwmc29mprskbx3j-ktls-utils-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/il93r5y9l9xiavdiq7x7bgpkn22i3gyi-ktls-utils-1.5.0-man \
  /nix/store/sysslwl4mrkhyxb8wrar3wl2xc87dwpx-ktls-utils-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ktls-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ktls-utils
