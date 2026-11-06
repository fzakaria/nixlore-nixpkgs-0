From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaegi: 0.16.1 -> 2.0.1
Date: Fri, 06 Nov 2026 01:43:23 +0000
Message-ID: <582933.c6674577296@nixpkgs.nixlore.dev>
In-Reply-To: <582933@nixpkgs.nixlore.dev>
References: <582933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582933#issuecomment-6674577296
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582933`
Commit: [`04a58ad8a69c726de572adf3a05e0403331858f2`](https://github.com/NixOS/nixpkgs/commit/04a58ad8a69c726de572adf3a05e0403331858f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04a58ad8a69c726de572adf3a05e0403331858f2..pull/582933/head))
Merge: [`50400cbfb189d12762dac558a34ecd846c4677fe`](https://github.com/NixOS/nixpkgs/commit/50400cbfb189d12762dac558a34ecd846c4677fe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145327333/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gs87mynhcvb8y6g5k5d7whd09m59868d-yaegi-0.16.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3ypls1vzcxcf0zdwsnbhd3c16hfjrzz-yaegi-0.16.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaegi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaegi
