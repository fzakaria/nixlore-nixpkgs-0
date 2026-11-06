From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfe: 2.1.11 -> 2.1.13
Date: Fri, 06 Nov 2026 01:56:06 +0000
Message-ID: <573184.c6674762030@nixpkgs.nixlore.dev>
In-Reply-To: <573184@nixpkgs.nixlore.dev>
References: <573184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573184#issuecomment-6674762030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 573184`
Commit: [`63b2ad59fee4ac9c1676464f3982b6a1c95467c8`](https://github.com/NixOS/nixpkgs/commit/63b2ad59fee4ac9c1676464f3982b6a1c95467c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63b2ad59fee4ac9c1676464f3982b6a1c95467c8..pull/573184/head))
Merge: [`fa432a191b4422f093bc8c38846715acbf93de47`](https://github.com/NixOS/nixpkgs/commit/fa432a191b4422f093bc8c38846715acbf93de47)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146778344/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bnzrjllywvgmvwcb67ghcvk5lqbszv31-xfe-2.1.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9kx2j94ba1gaa2mbp0v1bqlms3l7yxh-xfe-2.1.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xfe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xfe
