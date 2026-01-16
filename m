From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Fri, 16 Jan 2026 18:20:58 +0000
Message-ID: <479590.c3761259689@nixpkgs.nixlore.dev>
In-Reply-To: <479590@nixpkgs.nixlore.dev>
References: <479590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3761259689
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479590`
Commit: [`6985b6baa36701c6641bbfcc4274f9e8c48f4756`](https://github.com/NixOS/nixpkgs/commit/6985b6baa36701c6641bbfcc4274f9e8c48f4756) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6985b6baa36701c6641bbfcc4274f9e8c48f4756..pull/479590/head))
Merge: [`04e3633473e9b029512a3ed004b72d0b837084e9`](https://github.com/NixOS/nixpkgs/commit/04e3633473e9b029512a3ed004b72d0b837084e9)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21073222568

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/lklza119a035wifr764lqv6v3mqpqwzd-atuin-desktop-0.2.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2fvn6dw9ps7dwz4gq5sikwcbnqgl3gad-atuin-desktop-0.2.14
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/x1sbfmqsqi59cyb3p1f9xfjx7bxakk20-atuin-desktop-0.2.14
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qaqgxs9jd5l26z24vcqy4af5kyqyjzzk-atuin-desktop-0.2.14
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
