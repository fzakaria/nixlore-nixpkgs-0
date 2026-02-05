From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] atuin-desktop: 0.2.11 -> 0.2.19
Date: Thu, 05 Feb 2026 18:05:12 +0000
Message-ID: <487330.c3855322479@nixpkgs.nixlore.dev>
In-Reply-To: <487330@nixpkgs.nixlore.dev>
References: <487330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487330#issuecomment-3855322479
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487330`
Commit: [`96eba3980bc03781891cf342069ec82e42722708`](https://github.com/NixOS/nixpkgs/commit/96eba3980bc03781891cf342069ec82e42722708) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96eba3980bc03781891cf342069ec82e42722708..pull/487330/head))
Merge: [`1778fa856ce87405e08d267fd8cc1dff9521957a`](https://github.com/NixOS/nixpkgs/commit/1778fa856ce87405e08d267fd8cc1dff9521957a)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21720843297

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487330-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/ycym2hi930cvg5y0sh7rhcyp4hrjsfjx-atuin-desktop-0.2.19
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487330-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/bcdgbml77ixidrhs5q8wjpx8ms1vsm8m-atuin-desktop-0.2.19
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487330-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1465ii8x6k2vps2qkk4vg5ka0ah1qs8m-atuin-desktop-0.2.19
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487330-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/y3q1ffxwci8m4kayqrvnyl1sjnjai324-atuin-desktop-0.2.19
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
