From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aasvg: init at 0.5.2
Date: Mon, 30 Mar 2026 03:42:35 +0000
Message-ID: <488951.c4151952489@nixpkgs.nixlore.dev>
In-Reply-To: <488951@nixpkgs.nixlore.dev>
References: <488951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488951#issuecomment-4151952489
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#488951](https://github.com/NixOS/nixpkgs/pull/488951)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488951`
Commit: [`2fe27d55acac079971097cd102a91ee6ee4503bc`](https://github.com/NixOS/nixpkgs/commit/2fe27d55acac079971097cd102a91ee6ee4503bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fe27d55acac079971097cd102a91ee6ee4503bc..pull/488951/head))
Merge: [`91305081f07d3e3e78f8d39c8916c246b3c9eebb`](https://github.com/NixOS/nixpkgs/commit/91305081f07d3e3e78f8d39c8916c246b3c9eebb)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/23726826901

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488951-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/ri1vj25i1rlivpxfcrnj9bxdldz3g3h9-aasvg-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488951-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/02pn2yg79liir8pv8s0ck7l5pwsqdprj-aasvg-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488951-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/zddpa8krv38r5x2ahjgykk47fsxc29pj-aasvg-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aasvg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aasvg

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aasvg
