From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] atuin-desktop: 0.2.5 -> 0.2.11
Date: Thu, 18 Dec 2025 07:48:42 +0000
Message-ID: <471902.c3668845972@nixpkgs.nixlore.dev>
In-Reply-To: <471902@nixpkgs.nixlore.dev>
References: <471902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471902#issuecomment-3668845972
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471902`
Commit: [`564e3b4ca808fff19dd69b51519171ffaab9f4b2`](https://github.com/NixOS/nixpkgs/commit/564e3b4ca808fff19dd69b51519171ffaab9f4b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/564e3b4ca808fff19dd69b51519171ffaab9f4b2..pull/471902/head))
Merge: [`9e7df7566a76d22ec8e48db150e6fec5a15dd5bc`](https://github.com/NixOS/nixpkgs/commit/9e7df7566a76d22ec8e48db150e6fec5a15dd5bc)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20328671367

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471902-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/gi9pz5wbcrkygj21xpsplszimlznvq1x-atuin-desktop-0.2.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471902-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/hrflp17852s2snkw7f5hrnj2dfl4di41-atuin-desktop-0.2.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471902-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/gs25a0rx45b7kjjqr8c5a844nxibwixh-atuin-desktop-0.2.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471902-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/c7zy42sm1lww5bcys0yq3b3d3c5zp5sx-atuin-desktop-0.2.11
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
