From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.11.1 -> 3.11.2
Date: Sun, 08 Mar 2026 09:32:33 +0000
Message-ID: <497299.c4018723631@nixpkgs.nixlore.dev>
In-Reply-To: <497299@nixpkgs.nixlore.dev>
References: <497299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497299#issuecomment-4018723631
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497299`
Commit: [`b9270aba23f282ccf76000f37c04017e29ceb1bc`](https://github.com/NixOS/nixpkgs/commit/b9270aba23f282ccf76000f37c04017e29ceb1bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9270aba23f282ccf76000f37c04017e29ceb1bc..pull/497299/head))
Merge: [`1aab97fb6abf0d6e8c4eec9f395e7f9f07bf696e`](https://github.com/NixOS/nixpkgs/commit/1aab97fb6abf0d6e8c4eec9f395e7f9f07bf696e)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/22818271636

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497299-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/828wbxwg0k0kxr64qw0ah2pfnjrarf1x-hmcl-3.11.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497299-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/2nlhvwqgh1impgmviw274qmyn3slbrlc-hmcl-3.11.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497299-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1ayi5zvj0r08hp4z1j2gkrb13cirp9ac-hmcl-3.11.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497299-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/rc16msldxyasamp0c33yh6fp7dk8a25r-hmcl-3.11.2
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
