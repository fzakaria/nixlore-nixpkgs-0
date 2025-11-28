From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.1.11 -> 0.2.3
Date: Fri, 28 Nov 2025 12:37:29 +0000
Message-ID: <464818.c3589185712@nixpkgs.nixlore.dev>
In-Reply-To: <464818@nixpkgs.nixlore.dev>
References: <464818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464818#issuecomment-3589185712
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464818`
Commit: [`bb5cd4c0a133062d4673ad8bec11cdee3f301f0f`](https://github.com/NixOS/nixpkgs/commit/bb5cd4c0a133062d4673ad8bec11cdee3f301f0f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bb5cd4c0a133062d4673ad8bec11cdee3f301f0f..pull/464818/head))
Merge: [`3469f0d4e45fc820bd7297561222e8c90a7b105e`](https://github.com/NixOS/nixpkgs/commit/3469f0d4e45fc820bd7297561222e8c90a7b105e)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/19762791230

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464818-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6by0kb0dysspx86cka3kz923bhmf8cc5-atuin-desktop-0.2.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464818-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/zjqriwad025w0911x2kn0hmhfrccmbvw-atuin-desktop-0.2.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464818-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/dlphvf8nsm0pjj2kqwm82cmm4l1p63fg-atuin-desktop-0.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464818-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7wjwvhgslwcbsj807f40vkqxqgcskj1p-atuin-desktop-0.2.3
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
