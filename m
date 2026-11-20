From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haruna: 1.9.0 -> 1.9.1
Date: Fri, 20 Nov 2026 21:16:50 +0000
Message-ID: <590195.c7050829498@nixpkgs.nixlore.dev>
In-Reply-To: <590195@nixpkgs.nixlore.dev>
References: <590195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590195#issuecomment-7050829498
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590195`
Commit: [`75ff45dfe497afe722af1d51a756382c871bbdcf`](https://github.com/NixOS/nixpkgs/commit/75ff45dfe497afe722af1d51a756382c871bbdcf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75ff45dfe497afe722af1d51a756382c871bbdcf..pull/590195/head))
Merge: [`45ac50974da71bec6218639c44f7319cc5b87cc5`](https://github.com/NixOS/nixpkgs/commit/45ac50974da71bec6218639c44f7319cc5b87cc5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44818096429/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qrk5ndr5h710vv92zsk6y2ipyrw727p6-haruna-1.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41zdzcvpfk81crrp0zj9b7wgvia1qmkd-haruna-1.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- haruna

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- haruna
