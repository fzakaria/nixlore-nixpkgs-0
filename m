From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jawiki-all-titles-in-ns0: 0-unstable-2026-04-01 -> 0-unstable-2026-08-01
Date: Sun, 10 May 2026 13:00:41 +0000
Message-ID: <518222.c4415347636@nixpkgs.nixlore.dev>
In-Reply-To: <518222@nixpkgs.nixlore.dev>
References: <518222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518222#issuecomment-4415347636
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518222`
Commit: [`2e860e46298b498672f7292891a6b2e3f61bd694`](https://github.com/NixOS/nixpkgs/commit/2e860e46298b498672f7292891a6b2e3f61bd694) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e860e46298b498672f7292891a6b2e3f61bd694..pull/518222/head))
Merge: [`94d5377dee7e2760ada02e0c2530ef64d1ebd772`](https://github.com/NixOS/nixpkgs/commit/94d5377dee7e2760ada02e0c2530ef64d1ebd772)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/25628332589

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518222-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/dh1wfi9wgnlfm80bs4aiayfphav51rk9-fcitx5-mozc-2.30.5544.102 \
  /nix/store/22f3rf49iw3327lxz3ahc856iy9843nl-mozc-2.30.5544.102 \
  /nix/store/hbz9cp0b1knzds3lfixk9q1fzix02amb-mozc-2.30.5544.102
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518222-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://niks3-storage.gweb.ihavenojob.work' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  niks3-cache:RW+9UW/AgeDvEawJndPbzNVYQcDPjXA4J23srAi5+sE=
  ' \
  /nix/store/s0w9gl9gi869pd7fafd0nr5322blm2zv-fcitx5-mozc-2.30.5544.102 \
  /nix/store/yjdxsf575d95441aczljh3wrpqn2hxqv-mozc-2.30.5544.102 \
  /nix/store/iim2r8j9lnymhp9z8mqskah07baakv6g-mozc-2.30.5544.102
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- fcitx5-mozc-ut
- ibus-engines.mozc-ut
- mozc-ut

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- fcitx5-mozc-ut
- ibus-engines.mozc-ut
- mozc-ut

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
