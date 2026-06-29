From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] locker: init at 4.0.1
Date: Mon, 29 Jun 2026 16:04:13 +0000
Message-ID: <536702.c4834553417@nixpkgs.nixlore.dev>
In-Reply-To: <536702@nixpkgs.nixlore.dev>
References: <536702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536702#issuecomment-4834553417
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536702`
Commit: [`0ab7cd972d82041ba5162137f5ff4d1256fe8771`](https://github.com/NixOS/nixpkgs/commit/0ab7cd972d82041ba5162137f5ff4d1256fe8771) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ab7cd972d82041ba5162137f5ff4d1256fe8771..pull/536702/head))
Merge: [`1f88a1e503c8afbda972d4f1526c383673b57fcd`](https://github.com/NixOS/nixpkgs/commit/1f88a1e503c8afbda972d4f1526c383673b57fcd)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/28385194005/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/pjkmx6vb8wb6vbdikd5nc0z5k380kc20-locker-4.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/m3mws9r6j759hrn7kr8659ynbyfj4hqr-locker-4.0.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/rg2k0xrqcd6xg893s19pp6fdcb2hy6n2-locker-4.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/9ai61c77navyla8vnn26b9sf752dzy3s-locker-4.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- locker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- locker

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- locker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- locker
