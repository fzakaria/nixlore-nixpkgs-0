From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitex: init at 0.2.6
Date: Sat, 04 Apr 2026 10:52:55 +0000
Message-ID: <469016.c4186933094@nixpkgs.nixlore.dev>
In-Reply-To: <469016@nixpkgs.nixlore.dev>
References: <469016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469016#issuecomment-4186933094
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#469016](https://github.com/NixOS/nixpkgs/pull/469016)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469016`
Commit: [`1f5411102b37b0b388df97a1c7051faa2442c7d1`](https://github.com/NixOS/nixpkgs/commit/1f5411102b37b0b388df97a1c7051faa2442c7d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f5411102b37b0b388df97a1c7051faa2442c7d1..pull/469016/head))
Merge: [`66ad4c101defcc1a45389e617b3e49adcd60acd9`](https://github.com/NixOS/nixpkgs/commit/66ad4c101defcc1a45389e617b3e49adcd60acd9)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/23977274391

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469016-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5k684fldvfjawdn7l5mnz5kzh89igdcq-mitex-0.2.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469016-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/5syxdw4cf2i6ljaiq90siph36vlfzylh-mitex-0.2.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469016-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/2bdpi54a555l7qaw8v1jgcqpscggz9nn-mitex-0.2.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mitex

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mitex

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mitex
