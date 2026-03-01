From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nb: 7.25.0 -> 7.25.2
Date: Sun, 01 Mar 2026 10:46:50 +0000
Message-ID: <495482.c3979731215@nixpkgs.nixlore.dev>
In-Reply-To: <495482@nixpkgs.nixlore.dev>
References: <495482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495482#issuecomment-3979731215
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495482`
Commit: [`b509d6df99aed23992b75210a31fdd1072b8a7ee`](https://github.com/NixOS/nixpkgs/commit/b509d6df99aed23992b75210a31fdd1072b8a7ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b509d6df99aed23992b75210a31fdd1072b8a7ee..pull/495482/head))
Merge: [`86e93fcfb5a827c786f715750cedb38acfa267be`](https://github.com/NixOS/nixpkgs/commit/86e93fcfb5a827c786f715750cedb38acfa267be)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/22541701773

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495482-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/5gpzmyhf1w5lwv72ghkpkdpldpbbxk7p-nb-7.25.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495482-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/90awsjfnajlr5ir6y683hl5hi2kv46g7-nb-7.25.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495482-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/halbi24f7rwcdna6w7ca4q2ndl26axf6-nb-7.25.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495482-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mks9fpqmpiaqzy35a1lx8kpb1gzjsyy4-nb-7.25.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nb

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nb

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nb
