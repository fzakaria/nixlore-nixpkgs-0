From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.15.2 -> 3.15.4
Date: Thu, 14 May 2026 04:41:55 +0000
Message-ID: <520001.c4447593094@nixpkgs.nixlore.dev>
In-Reply-To: <520001@nixpkgs.nixlore.dev>
References: <520001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520001#issuecomment-4447593094
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#520001](https://github.com/NixOS/nixpkgs/pull/520001)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520001`
Commit: [`edf61b9acb835a4bd455822b370fc9189f9e6404`](https://github.com/NixOS/nixpkgs/commit/edf61b9acb835a4bd455822b370fc9189f9e6404) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edf61b9acb835a4bd455822b370fc9189f9e6404..pull/520001/head))
Merge: [`0ecd189a8ab4cc7d400e315608bfdae25349c1fb`](https://github.com/NixOS/nixpkgs/commit/0ecd189a8ab4cc7d400e315608bfdae25349c1fb)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/25841105494

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520001-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/9cixm8d8a4390prx6isjyipc0hcgvjhz-ovito-3.15.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520001-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/fnzp9xn533hinvgf9bicn63rpyd3wxak-ovito-3.15.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ovito

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ovito

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
