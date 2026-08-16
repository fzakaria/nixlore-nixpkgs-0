From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hqplayer-desktop: 5.16.2-43 -> 6.0.2-3
Date: Sun, 16 Aug 2026 06:23:25 +0000
Message-ID: <553185.c5306103598@nixpkgs.nixlore.dev>
In-Reply-To: <553185@nixpkgs.nixlore.dev>
References: <553185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553185#issuecomment-5306103598
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 553185`
Commit: [`8b826cd88e287fe006b0406918dad7000782625d`](https://github.com/NixOS/nixpkgs/commit/8b826cd88e287fe006b0406918dad7000782625d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b826cd88e287fe006b0406918dad7000782625d..pull/553185/head))
Merge: [`dd8218956da60416255ad2875b97b131c61b253d`](https://github.com/NixOS/nixpkgs/commit/dd8218956da60416255ad2875b97b131c61b253d)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31931182122/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kz678fwq8fvc4kb2pkbz7salb82j7jsr-hqplayer-desktop-6.0.2-3-doc \
  /nix/store/axqfx4bxp801h9cw28l1aqdx9n631p1r-hqplayer-desktop-6.0.2-3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p46vbsrh68y7vh2zcmmfz32n0a576hck-hqplayer-desktop-6.0.2-3-doc \
  /nix/store/zqv0sblnv5s2libl44iyrwfav9b50s4m-hqplayer-desktop-6.0.2-3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hqplayer-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hqplayer-desktop
