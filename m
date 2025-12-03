From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] atuin-desktop: 0.2.3 -> 0.2.4
Date: Wed, 03 Dec 2025 16:51:54 +0000
Message-ID: <467528.c3607818044@nixpkgs.nixlore.dev>
In-Reply-To: <467528@nixpkgs.nixlore.dev>
References: <467528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467528#issuecomment-3607818044
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467528`
Commit: [`fb826a237646ff0442ab7204294829893157c964`](https://github.com/NixOS/nixpkgs/commit/fb826a237646ff0442ab7204294829893157c964) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb826a237646ff0442ab7204294829893157c964..pull/467528/head))
Merge: [`7f754e88e49ed8a6b226a5e339b620e975ff2ddc`](https://github.com/NixOS/nixpkgs/commit/7f754e88e49ed8a6b226a5e339b620e975ff2ddc)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/19901580893

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467528-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/fwvxqjkvyqrf8g0rdislh090lklygjyh-atuin-desktop-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467528-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7r7jzxm3h1y3593jyrwxa27f7l4ipz8q-atuin-desktop-0.2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467528-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5jd7r158iir3a2zk2k616qgxklsx016h-atuin-desktop-0.2.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467528-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5q9rczaz517r2m2lv38af251r8ca74s2-atuin-desktop-0.2.4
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
