From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wealthfolio-server: 3.13.0 -> 3.13.1
Date: Fri, 20 Nov 2026 11:14:21 +0000
Message-ID: <590769.c7038116447@nixpkgs.nixlore.dev>
In-Reply-To: <590769@nixpkgs.nixlore.dev>
References: <590769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590769#issuecomment-7038116447
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 590769`
Commit: [`96582a4b8df3afe0cedf3f15d24810085619e3ef`](https://github.com/NixOS/nixpkgs/commit/96582a4b8df3afe0cedf3f15d24810085619e3ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96582a4b8df3afe0cedf3f15d24810085619e3ef..pull/590769/head))
Merge: [`ad3b07a4eb491c7f2ba112cd82e41cf5bce0372e`](https://github.com/NixOS/nixpkgs/commit/ad3b07a4eb491c7f2ba112cd82e41cf5bce0372e)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/44722104135/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/w27zl0a548d4ba4hm3drbvpiqdq6ag7z-wealthfolio-server-3.13.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/s6rhjxffkgxs3caf924ixsr5l859y9sl-wealthfolio-server-3.13.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- wealthfolio-server

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- wealthfolio-server

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
