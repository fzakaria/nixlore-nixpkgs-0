From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aasvg: init at 0.5.2
Date: Thu, 19 Mar 2026 08:55:22 +0000
Message-ID: <488951.c4088691221@nixpkgs.nixlore.dev>
In-Reply-To: <488951@nixpkgs.nixlore.dev>
References: <488951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488951#issuecomment-4088691221
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#488951](https://github.com/NixOS/nixpkgs/pull/488951)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488951`
Commit: [`96b38d88108ff32d226101d324f2b9ae442e5bf7`](https://github.com/NixOS/nixpkgs/commit/96b38d88108ff32d226101d324f2b9ae442e5bf7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96b38d88108ff32d226101d324f2b9ae442e5bf7..pull/488951/head))
Merge: [`f8a8b4468660c3c9e59da2988ba3fbfebdcc1bae`](https://github.com/NixOS/nixpkgs/commit/f8a8b4468660c3c9e59da2988ba3fbfebdcc1bae)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/23286954576

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488951-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/2y5spap8gwz6l0njpq8p6p0sabx4zwk9-aasvg-0.4.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488951-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/77hisr590ky8iykkyd2rz1d2jyylcda8-aasvg-0.4.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488951-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/b7flr71kldg5s17qn95kllw6ll3dhdxh-aasvg-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-488951-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/05l284sz7wsirzcw3bjhdgkbl32mngsz-aasvg-0.4.3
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aasvg

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aasvg
