From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scite: 5.6.5 -> 5.7.0
Date: Fri, 06 Nov 2026 02:05:41 +0000
Message-ID: <555281.c6674903191@nixpkgs.nixlore.dev>
In-Reply-To: <555281@nixpkgs.nixlore.dev>
References: <555281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555281#issuecomment-6674903191
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 555281`
Commit: [`a95f991abdd1d02731df2a913512445fd42557af`](https://github.com/NixOS/nixpkgs/commit/a95f991abdd1d02731df2a913512445fd42557af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a95f991abdd1d02731df2a913512445fd42557af..pull/555281/head))
Merge: [`2df269cacc66eaed87cd85abe7ef22e6f9a9966d`](https://github.com/NixOS/nixpkgs/commit/2df269cacc66eaed87cd85abe7ef22e6f9a9966d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42147467871/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92y4gj44zvdwxfkprq5c3fwhlrg83mdm-scite-5.6.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d30kl5i7xjj5lj3fq60z4id0hi2wfy5v-scite-5.6.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- scite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- scite
