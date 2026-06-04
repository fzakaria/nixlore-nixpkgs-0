From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 5.10.0 -> 5.10.1
Date: Thu, 04 Jun 2026 08:04:38 +0000
Message-ID: <527883.c4620212235@nixpkgs.nixlore.dev>
In-Reply-To: <527883@nixpkgs.nixlore.dev>
References: <527883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527883#issuecomment-4620212235
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527883`
Commit: [`8fd11720cee49b3588ce4a4a916401959499f0ef`](https://github.com/NixOS/nixpkgs/commit/8fd11720cee49b3588ce4a4a916401959499f0ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fd11720cee49b3588ce4a4a916401959499f0ef..pull/527883/head))
Merge: [`8800c7058f86b9c6d6c2a3b5e9632be9fb394078`](https://github.com/NixOS/nixpkgs/commit/8800c7058f86b9c6d6c2a3b5e9632be9fb394078)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26938783478

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527883-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6vwf3mhzdkcswfc591ykgl5pmlx9fi5c-matomo-5.10.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527883-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vyzfb5y5v69spafvh8pncsawys1rl74l-matomo-5.10.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527883-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8yr8acfw7k3pvvbv1phs65l4xkwqgdvn-matomo-5.10.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527883-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w6cn05ghmj2d1v0fzqklg7hhycfjah88-matomo-5.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matomo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matomo

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- matomo

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- matomo
