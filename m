From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Tue, 03 Feb 2026 18:56:28 +0000
Message-ID: <479590.c3843085213@nixpkgs.nixlore.dev>
In-Reply-To: <479590@nixpkgs.nixlore.dev>
References: <479590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3843085213
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479590`
Commit: [`c79a8f7269de08d4d3dd119e4bba4cfd6cd87d70`](https://github.com/NixOS/nixpkgs/commit/c79a8f7269de08d4d3dd119e4bba4cfd6cd87d70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c79a8f7269de08d4d3dd119e4bba4cfd6cd87d70..pull/479590/head))
Merge: [`90c323adb7605a802b3b38883489320ccd3ada8d`](https://github.com/NixOS/nixpkgs/commit/90c323adb7605a802b3b38883489320ccd3ada8d)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21641471373

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/fj8sksaj52sm11xlhgs77ifdxswc4mrq-atuin-desktop-0.2.19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/s9936a63k8jj4f52d64cs7gkldv0criw-atuin-desktop-0.2.19
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/8w3fys2kz08sphna7vgksgdw60jci4fh-atuin-desktop-0.2.19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5svj7bnk1fv4srik0cnpsa61n9q5lr7s-atuin-desktop-0.2.19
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
