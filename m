From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materia-theme: reinit without gtk-engine-murrine
Date: Thu, 01 Oct 2026 17:15:16 +0000
Message-ID: <556957.c5936625009@nixpkgs.nixlore.dev>
In-Reply-To: <556957@nixpkgs.nixlore.dev>
References: <556957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556957#issuecomment-5936625009
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 556957`
Commit: [`60d252d6491684a698b8543d49adbdca02530043`](https://github.com/NixOS/nixpkgs/commit/60d252d6491684a698b8543d49adbdca02530043) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60d252d6491684a698b8543d49adbdca02530043..pull/556957/head))
Merge: [`eb0213032c41e5fb17817118ffee35e9cfb3cc5a`](https://github.com/NixOS/nixpkgs/commit/eb0213032c41e5fb17817118ffee35e9cfb3cc5a)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/36897675539/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/cfr4a5j0hn7ijad1za3gl1nvvyd0m4b6-materia-theme-transparent-0-unstable-2021-03-22 \
  /nix/store/48zc9pds06104nhy7n2xwhqg8yws88jp-materia-theme-20210322
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/x6grqchbm3b1i80fphiiybz13yrv59wf-materia-theme-transparent-0-unstable-2021-03-22 \
  /nix/store/3vnwbpi0j47vxrvw5q3l25bvj3pzxzbn-materia-theme-20210322
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- materia-theme
- materia-theme-transparent

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- materia-theme
- materia-theme-transparent
