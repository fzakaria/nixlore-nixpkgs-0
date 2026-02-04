From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: bump electron to v39
Date: Wed, 04 Feb 2026 05:12:58 +0000
Message-ID: <486574.c3845365397@nixpkgs.nixlore.dev>
In-Reply-To: <486574@nixpkgs.nixlore.dev>
References: <486574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486574#issuecomment-3845365397
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486574`
Commit: [`1324fb4122a7ba788ef26b080d0d5fd8dec11d2b`](https://github.com/NixOS/nixpkgs/commit/1324fb4122a7ba788ef26b080d0d5fd8dec11d2b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1324fb4122a7ba788ef26b080d0d5fd8dec11d2b..pull/486574/head))
Merge: [`43ef25b0c1d9cf05fc402a8508e4fd6407e9aa98`](https://github.com/NixOS/nixpkgs/commit/43ef25b0c1d9cf05fc402a8508e4fd6407e9aa98)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/21659167681

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486574-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/2mfmf2dv0skbipxb7hck05jrhcl5kr5x-super-productivity-17.0.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486574-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/vhfdqv8q5a94wg73l0mk9kadm1d9kyb3-super-productivity-17.0.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486574-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/z7j5wh372wnh7j27jphpg005rsni6h86-super-productivity-17.0.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486574-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/4i7qvcv4s0rxf54iri1m97qkzlxi89xb-super-productivity-17.0.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity
