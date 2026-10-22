From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: 1.3.7 -> 1.3.9
Date: Thu, 22 Oct 2026 05:31:25 +0000
Message-ID: <572913.c6333527780@nixpkgs.nixlore.dev>
In-Reply-To: <572913@nixpkgs.nixlore.dev>
References: <572913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572913#issuecomment-6333527780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572913`
Commit: [`6b986fd70c2a7cac42324e87b8f26b2c60a98635`](https://github.com/NixOS/nixpkgs/commit/6b986fd70c2a7cac42324e87b8f26b2c60a98635) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b986fd70c2a7cac42324e87b8f26b2c60a98635..pull/572913/head))
Merge: [`e223167a0371a452963981f59db6ddd2346f35de`](https://github.com/NixOS/nixpkgs/commit/e223167a0371a452963981f59db6ddd2346f35de)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39444531314/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/znh2b8rsbyr6k398gyyi8h5z64ikmqmc-hey-mail-1.3.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hey-mail

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
