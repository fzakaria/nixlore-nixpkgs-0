From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.1.11 -> 0.2.3
Date: Wed, 26 Nov 2025 06:58:17 +0000
Message-ID: <464818.c3579626742@nixpkgs.nixlore.dev>
In-Reply-To: <464818@nixpkgs.nixlore.dev>
References: <464818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464818#issuecomment-3579626742
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464818`
Commit: [`74f1d400a9a05a6ef63f03c328ff027542be00ea`](https://github.com/NixOS/nixpkgs/commit/74f1d400a9a05a6ef63f03c328ff027542be00ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74f1d400a9a05a6ef63f03c328ff027542be00ea..pull/464818/head))
Merge: [`3c6b15eccdd15600199355313dc65f129f481c80`](https://github.com/NixOS/nixpkgs/commit/3c6b15eccdd15600199355313dc65f129f481c80)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/19694025041

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464818-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qybswhcdkl0z98wfxpa9iqjz62xmcxgn-atuin-desktop-0.2.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464818-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/aqmkpvj3il9yy4kfkpndsjmlvmq0d91c-atuin-desktop-0.2.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464818-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/xrhnl647ni9zcvvv9lzhfpgkq26ygkpy-atuin-desktop-0.2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464818-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5lqml4ajdmg4y5nsmdf1fignpp3x3ibs-atuin-desktop-0.2.2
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
