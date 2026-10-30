From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.62.0 -> 1.63.0
Date: Fri, 30 Oct 2026 08:37:23 +0000
Message-ID: <579768.c6518634390@nixpkgs.nixlore.dev>
In-Reply-To: <579768@nixpkgs.nixlore.dev>
References: <579768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579768#issuecomment-6518634390
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579768`
Commit: [`9132bae6d2ea98c34c76670ca2fa441fbad41a49`](https://github.com/NixOS/nixpkgs/commit/9132bae6d2ea98c34c76670ca2fa441fbad41a49) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9132bae6d2ea98c34c76670ca2fa441fbad41a49..pull/579768/head))
Merge: [`0acc0e846e626012bcbc434caa2e11a7fb5f3b5a`](https://github.com/NixOS/nixpkgs/commit/0acc0e846e626012bcbc434caa2e11a7fb5f3b5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41026040352/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rf4a1nbn875zicmsvxn76bilwjc6lk4w-jdt-language-server-1.63.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asi89glp6kynsvvmjjcj6sa628sxr0ww-jdt-language-server-1.63.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0jhbbww30y97mkq38x8w9iky0sdprkg-jdt-language-server-1.63.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jdt-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jdt-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jdt-language-server
