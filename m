From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epic-games-launcher: 0.122.0 -> 0.127.0
Date: Fri, 04 Dec 2026 05:48:32 +0000
Message-ID: <597353.c7402761018@nixpkgs.nixlore.dev>
In-Reply-To: <597353@nixpkgs.nixlore.dev>
References: <597353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597353#issuecomment-7402761018
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597353`
Commit: [`eb93b255cc1f9a9f469aa532500b4fd5143a4841`](https://github.com/NixOS/nixpkgs/commit/eb93b255cc1f9a9f469aa532500b4fd5143a4841) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb93b255cc1f9a9f469aa532500b4fd5143a4841..pull/597353/head))
Merge: [`7c03de4ad9555d535d1b497857c0826bc74158f0`](https://github.com/NixOS/nixpkgs/commit/7c03de4ad9555d535d1b497857c0826bc74158f0)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/47275786574/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/3napdx1p7i8d02n4f27vd6phajs6xsm2-epic-games-launcher-0.127.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- epic-games-launcher

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
