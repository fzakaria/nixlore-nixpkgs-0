From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Tue, 13 Jan 2026 08:04:34 +0000
Message-ID: <479590.c3742666499@nixpkgs.nixlore.dev>
In-Reply-To: <479590@nixpkgs.nixlore.dev>
References: <479590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3742666499
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479590`
Commit: [`264b7eef00452c7df0dd6c16fb00d46d2af62305`](https://github.com/NixOS/nixpkgs/commit/264b7eef00452c7df0dd6c16fb00d46d2af62305) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/264b7eef00452c7df0dd6c16fb00d46d2af62305..pull/479590/head))
Merge: [`20aaeb13ddba837db4390c2675f6afe5a3b18592`](https://github.com/NixOS/nixpkgs/commit/20aaeb13ddba837db4390c2675f6afe5a3b18592)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20947603999

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/8hgwbzr9k6py9z9vvgnwcs7sfg1nssr5-atuin-desktop-0.2.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/703yjb1zxbfjhi2zjymrvqs3wjlv6rsz-atuin-desktop-0.2.12
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/yxpc057jj9xcaxs197vf41hzldaw13mp-atuin-desktop-0.2.12
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/k8y0cipvlnszw0lk44l98fsdgzb4k09z-atuin-desktop-0.2.12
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
