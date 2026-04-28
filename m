From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: init at 1.8.0
Date: Tue, 28 Apr 2026 16:12:26 +0000
Message-ID: <511999.c4337073082@nixpkgs.nixlore.dev>
In-Reply-To: <511999@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999#issuecomment-4337073082
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#511999](https://github.com/NixOS/nixpkgs/pull/511999)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511999`
Commit: [`68587d6521d81e53d8dc6963756dac288cccbb50`](https://github.com/NixOS/nixpkgs/commit/68587d6521d81e53d8dc6963756dac288cccbb50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68587d6521d81e53d8dc6963756dac288cccbb50..pull/511999/head))
Merge: [`f8fda159959455e5e8fec52782e3de5945fd8753`](https://github.com/NixOS/nixpkgs/commit/f8fda159959455e5e8fec52782e3de5945fd8753)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/25061336078

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/66wdrjg4awc6vqcp0gybii7jqay5w33b-aube-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/jk3zvrcprb01cfkxhd0n0xvq60njb7m7-aube-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/vyxlqqn4414pq71drklbdrsmn2lv2bz2-aube-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aube

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- aube
