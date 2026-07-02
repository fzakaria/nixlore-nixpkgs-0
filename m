From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: init at 0.5.26
Date: Thu, 02 Jul 2026 10:48:34 +0000
Message-ID: <537759.c4864875725@nixpkgs.nixlore.dev>
In-Reply-To: <537759@nixpkgs.nixlore.dev>
References: <537759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537759#issuecomment-4864875725
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 537759`
Commit: [`0950478c3c3985db4c62e2c2c2e4a08d99375209`](https://github.com/NixOS/nixpkgs/commit/0950478c3c3985db4c62e2c2c2e4a08d99375209) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0950478c3c3985db4c62e2c2c2e4a08d99375209..pull/537759/head))
Merge: [`f2549334a7b11ca0174c12f2f95f2f785d9d2acc`](https://github.com/NixOS/nixpkgs/commit/f2549334a7b11ca0174c12f2f95f2f785d9d2acc)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/28584131308/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/w50hfrxh2j5dwzak4s8hg90x4br6iw0k-folia-major-0.5.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/pg767vh2kah8is3fyx5793f5v3igp3gr-folia-major-0.5.18
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- folia-major

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- folia-major
