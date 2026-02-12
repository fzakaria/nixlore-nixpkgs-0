From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.9.10 -> 0.9.11
Date: Thu, 12 Feb 2026 05:37:22 +0000
Message-ID: <489647.c3888783733@nixpkgs.nixlore.dev>
In-Reply-To: <489647@nixpkgs.nixlore.dev>
References: <489647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489647#issuecomment-3888783733
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489647`
Commit: [`c6ddf8e58073789b9110c4b95d19b3c4eaedbedd`](https://github.com/NixOS/nixpkgs/commit/c6ddf8e58073789b9110c4b95d19b3c4eaedbedd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c6ddf8e58073789b9110c4b95d19b3c4eaedbedd..pull/489647/head))
Merge: [`905ce855b27bfd27be4daf1c633b6ac2076fb945`](https://github.com/NixOS/nixpkgs/commit/905ce855b27bfd27be4daf1c633b6ac2076fb945)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/21934743018

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489647-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/xj8l4j0iihk6ijz5s58803n8pxhp1wg8-jjui-0.9.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489647-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/0j2wqlv15nj55skibcy4wlj6xsirl64b-jjui-0.9.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489647-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/kj11h0vw2msx50vhw8q9acd6lfr679p1-jjui-0.9.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489647-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/y88pwswnyvllz9jzs3lzgi4bjsmxfy15-jjui-0.9.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui
