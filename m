From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.19 -> 0.2.20
Date: Sun, 15 Feb 2026 01:55:10 +0000
Message-ID: <490542.c3903013444@nixpkgs.nixlore.dev>
In-Reply-To: <490542@nixpkgs.nixlore.dev>
References: <490542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490542#issuecomment-3903013444
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490542`
Commit: [`f17255dfff883091bf69303c0a3280e3c284a62c`](https://github.com/NixOS/nixpkgs/commit/f17255dfff883091bf69303c0a3280e3c284a62c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f17255dfff883091bf69303c0a3280e3c284a62c..pull/490542/head))
Merge: [`0d2c76e420ac160e7c3a123fff63e32e6ea136a1`](https://github.com/NixOS/nixpkgs/commit/0d2c76e420ac160e7c3a123fff63e32e6ea136a1)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22026938936

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490542-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/km6d32f397xvkpp9hw6c80bgqgqsqvnb-atuin-desktop-0.2.20
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490542-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/d2y7ln5mn2an6l6gm767xipywf5iw6id-atuin-desktop-0.2.20
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490542-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qqfwsnqpny7099cgn3zkgbdrz7d4crn8-atuin-desktop-0.2.20
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490542-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/8155szx6l83krb2np1jxvh5xshkm2g45-atuin-desktop-0.2.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop
