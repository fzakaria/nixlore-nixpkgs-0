From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budslink: init at 0.2.1
Date: Fri, 09 Oct 2026 20:31:41 +0000
Message-ID: <564679.c6088763840@nixpkgs.nixlore.dev>
In-Reply-To: <564679@nixpkgs.nixlore.dev>
References: <564679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564679#issuecomment-6088763840
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8d5c5bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/8d5c5bd327a182770c4c97f91d7e5c36455803d4))

Command: `nixpkgs-review pr 564679`
Commit: [`d2d2b17c6382421d6658653a599b7d598730b086`](https://github.com/NixOS/nixpkgs/commit/d2d2b17c6382421d6658653a599b7d598730b086) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2d2b17c6382421d6658653a599b7d598730b086..pull/564679/head))
Merge: [`932a043faf58e28f06265744df9a1e0db564c926`](https://github.com/NixOS/nixpkgs/commit/932a043faf58e28f06265744df9a1e0db564c926)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/37987141460/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/2qmyb9s6pvndi06ddacjfbhm1d2yc6n1-budslink-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/8sv1nd56as86wp5mfixnhaakq0a0pkdy-budslink-0.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- budslink

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- budslink

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
