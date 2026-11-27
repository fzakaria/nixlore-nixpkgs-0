From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] med: 4.0.1 -> 4.0.2
Date: Fri, 27 Nov 2026 03:40:38 +0000
Message-ID: <593943.c7209181891@nixpkgs.nixlore.dev>
In-Reply-To: <593943@nixpkgs.nixlore.dev>
References: <593943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593943#issuecomment-7209181891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593943`
Commit: [`305ae4d22996d569139878f57def5d9a469817d5`](https://github.com/NixOS/nixpkgs/commit/305ae4d22996d569139878f57def5d9a469817d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/305ae4d22996d569139878f57def5d9a469817d5..pull/593943/head))
Merge: [`8abc78aad461c5fdd710c531b7c3c0731027f924`](https://github.com/NixOS/nixpkgs/commit/8abc78aad461c5fdd710c531b7c3c0731027f924)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45935310513/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ax393iacfj564misvfslcyc4bbk9v07r-med-4.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n35sig95w19klf0i6i7frdfrn9w136f0-med-4.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- med

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- med
