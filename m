From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: init at 0.5.26
Date: Sun, 12 Jul 2026 17:14:01 +0000
Message-ID: <537759.c4952055758@nixpkgs.nixlore.dev>
In-Reply-To: <537759@nixpkgs.nixlore.dev>
References: <537759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537759#issuecomment-4952055758
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 537759`
Commit: [`2c9bd5b0a7b78b3b986236f15c31a8dd28708801`](https://github.com/NixOS/nixpkgs/commit/2c9bd5b0a7b78b3b986236f15c31a8dd28708801) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c9bd5b0a7b78b3b986236f15c31a8dd28708801..pull/537759/head))
Merge: [`2c7ddc31c9394de687bed1bc2c4504f97f23a074`](https://github.com/NixOS/nixpkgs/commit/2c7ddc31c9394de687bed1bc2c4504f97f23a074)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/29201470580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/wkgy3qyx2wajvnw1fvxs4p5jql3k0kmx-folia-major-0.5.26
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/w8kpjkkgj9gswhv3vqxfdypi805c9ibv-folia-major-0.5.26
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- folia-major

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- folia-major
