From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitify: 6.16.0 -> 6.17.0
Date: Mon, 02 Feb 2026 06:00:50 +0000
Message-ID: <486007.c3833098511@nixpkgs.nixlore.dev>
In-Reply-To: <486007@nixpkgs.nixlore.dev>
References: <486007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486007#issuecomment-3833098511
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486007`
Commit: [`6f767c893bd69e0ead73d0b794ea341f253e3807`](https://github.com/NixOS/nixpkgs/commit/6f767c893bd69e0ead73d0b794ea341f253e3807) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f767c893bd69e0ead73d0b794ea341f253e3807..pull/486007/head))
Merge: [`b7af29385b984214f286b14df03cb5f7a6d76021`](https://github.com/NixOS/nixpkgs/commit/b7af29385b984214f286b14df03cb5f7a6d76021)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/21578847879

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486007-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/vv4xa0qwxmnyqn1q1syf1b8mi8zfq6cf-gitify-6.17.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-486007-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/5nf0nbjlp0zac0h6zvnk5vz4kpm5fmc6-gitify-6.17.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486007-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/kcyyvrn9jk8vwg1m9mm8h7rad3al6k7n-gitify-6.17.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-486007-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/fdcn7i6fzmcmn2q3rjnbbzdikhmpixvi-gitify-6.17.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitify

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitify

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitify
