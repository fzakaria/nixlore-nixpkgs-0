From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stelliberty: 2.0.25 -> 2.0.36
Date: Wed, 30 Sep 2026 09:55:44 +0000
Message-ID: <568252.c5908811800@nixpkgs.nixlore.dev>
In-Reply-To: <568252@nixpkgs.nixlore.dev>
References: <568252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568252#issuecomment-5908811800
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 568252`
Commit: [`60457743e4747e2a3bd6ba233ed10388926beefd`](https://github.com/NixOS/nixpkgs/commit/60457743e4747e2a3bd6ba233ed10388926beefd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60457743e4747e2a3bd6ba233ed10388926beefd..pull/568252/head))
Merge: [`88f24b7bcde0a6e10765524cb6d009667394f49e`](https://github.com/NixOS/nixpkgs/commit/88f24b7bcde0a6e10765524cb6d009667394f49e)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/36698478212/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8qj8mnrh51pncg511nh017w512w9226j-stelliberty-2.0.36
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/8j8am1j5ahnza60bzh0qgr2qb6rpjhbi-stelliberty-2.0.36
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- stelliberty

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- stelliberty
