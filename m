From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns: 5.1.5 -> 5.1.7
Date: Fri, 27 Nov 2026 03:54:36 +0000
Message-ID: <593930.c7209367095@nixpkgs.nixlore.dev>
In-Reply-To: <593930@nixpkgs.nixlore.dev>
References: <593930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593930#issuecomment-7209367095
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593930`
Commit: [`ca8d18aa9a2dc24a0e9448db67833522154f79a7`](https://github.com/NixOS/nixpkgs/commit/ca8d18aa9a2dc24a0e9448db67833522154f79a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca8d18aa9a2dc24a0e9448db67833522154f79a7..pull/593930/head))
Merge: [`ed9836aed072f05a583e4c519c41b9814d920046`](https://github.com/NixOS/nixpkgs/commit/ed9836aed072f05a583e4c519c41b9814d920046)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935689518/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zc85cwhxg3hyn6qvh4gm4lrbacn3xjb-pdns-5.1.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a7r6645czs7mzj00qpcgjl7wcpkwcran-pdns-5.1.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pdns

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pdns
