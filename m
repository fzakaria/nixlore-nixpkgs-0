From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stelliberty: init at 2.0.23
Date: Sat, 25 Jul 2026 00:04:18 +0000
Message-ID: <545174.c5075712245@nixpkgs.nixlore.dev>
In-Reply-To: <545174@nixpkgs.nixlore.dev>
References: <545174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545174#issuecomment-5075712245
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 545174`
Commit: [`0139cf7570ea5b219aa50a79cc5d86c1c124d212`](https://github.com/NixOS/nixpkgs/commit/0139cf7570ea5b219aa50a79cc5d86c1c124d212) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0139cf7570ea5b219aa50a79cc5d86c1c124d212..pull/545174/head))
Merge: [`e0b5deba18ae0a0800cce360791aadff9d66396a`](https://github.com/NixOS/nixpkgs/commit/e0b5deba18ae0a0800cce360791aadff9d66396a)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/30135097770/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/h5bhhmgf5r499iaksbha4bw9pmv4kxy5-stelliberty-2.0.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/lbya8x635c4gvvgm7zd3ag1w7ar51fa1-stelliberty-2.0.12
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- stelliberty

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- stelliberty
