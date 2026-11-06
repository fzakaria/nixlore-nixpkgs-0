From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 2.150.0 -> 2.151.0
Date: Fri, 06 Nov 2026 01:41:07 +0000
Message-ID: <582940.c6674533047@nixpkgs.nixlore.dev>
In-Reply-To: <582940@nixpkgs.nixlore.dev>
References: <582940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582940#issuecomment-6674533047
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582940`
Commit: [`3256d9ecfac9cd1fcca3bfc872b33788b1a33bd5`](https://github.com/NixOS/nixpkgs/commit/3256d9ecfac9cd1fcca3bfc872b33788b1a33bd5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3256d9ecfac9cd1fcca3bfc872b33788b1a33bd5..pull/582940/head))
Merge: [`8f4fac679042d15b87769a65252892b738a3fd4e`](https://github.com/NixOS/nixpkgs/commit/8f4fac679042d15b87769a65252892b738a3fd4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42145195629/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8m9mcrd3viapzhmcg6vmqai7ryqsxw7-mendeley-2.151.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mendeley

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
