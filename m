From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.11 -> 0.2.19
Date: Sat, 17 Jan 2026 10:04:36 +0000
Message-ID: <479590.c3762979465@nixpkgs.nixlore.dev>
In-Reply-To: <479590@nixpkgs.nixlore.dev>
References: <479590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479590#issuecomment-3762979465
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479590`
Commit: [`8c9e3ea9fb5b2ad032511bc835302b53d65a1316`](https://github.com/NixOS/nixpkgs/commit/8c9e3ea9fb5b2ad032511bc835302b53d65a1316) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c9e3ea9fb5b2ad032511bc835302b53d65a1316..pull/479590/head))
Merge: [`47c03f2e3d7b9d7fe2ed863ddff44666e66396cd`](https://github.com/NixOS/nixpkgs/commit/47c03f2e3d7b9d7fe2ed863ddff44666e66396cd)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21091708583

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/zdfy0m2sqrhhl828zylr4z1fh8gnxq2w-atuin-desktop-0.2.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/m7df5l26brv1a01x6y62blj99chwmprc-atuin-desktop-0.2.15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/kd3l2226zbv0w7371kbabv82ginbc1yg-atuin-desktop-0.2.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479590-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/3mjp50afmk15m34cy2piwpq88in2h2f2-atuin-desktop-0.2.15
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
