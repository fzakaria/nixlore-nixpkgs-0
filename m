From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.14.1 -> 3.15.1
Date: Wed, 17 Jun 2026 04:04:14 +0000
Message-ID: <532495.c4725805167@nixpkgs.nixlore.dev>
In-Reply-To: <532495@nixpkgs.nixlore.dev>
References: <532495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532495#issuecomment-4725805167
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 532495`
Commit: [`ea6e6771629a1bbcd5e3505e978ad952448b7a0c`](https://github.com/NixOS/nixpkgs/commit/ea6e6771629a1bbcd5e3505e978ad952448b7a0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea6e6771629a1bbcd5e3505e978ad952448b7a0c..pull/532495/head))
Merge: [`736a4475d5c61a620ce44d83fcb88620c97bb3c1`](https://github.com/NixOS/nixpkgs/commit/736a4475d5c61a620ce44d83fcb88620c97bb3c1)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/27664765525/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/626sbsbqymprrh5bk8ifa6hrmyyry342-hmcl-3.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zsmljcnms9b0diz8jim7k1jm6siyz49x-hmcl-3.15.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/ichigdw0wj1zrfpm1z2ssiicyxlzzqbc-hmcl-3.15.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/zanx8z0d2crqrbv81xn922msybdyvn02-hmcl-3.15.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hmcl
