From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: 1.23.2 -> 1.23.3
Date: Fri, 06 Nov 2026 02:43:29 +0000
Message-ID: <583474.c6675435206@nixpkgs.nixlore.dev>
In-Reply-To: <583474@nixpkgs.nixlore.dev>
References: <583474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583474#issuecomment-6675435206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583474`
Commit: [`22bf9738461ba58855fc9c03185798d4f57e55c2`](https://github.com/NixOS/nixpkgs/commit/22bf9738461ba58855fc9c03185798d4f57e55c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22bf9738461ba58855fc9c03185798d4f57e55c2..pull/583474/head))
Merge: [`28f5aa3098fb9ab272c52354ca148ad2da9352c7`](https://github.com/NixOS/nixpkgs/commit/28f5aa3098fb9ab272c52354ca148ad2da9352c7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42141854382/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ng51j7p6m5m27czabc97bn1fknsd1ag-gale-1.23.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hac0p61c32n2wq92vqn4lfj442c4pg75-gale-1.23.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gale

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gale
