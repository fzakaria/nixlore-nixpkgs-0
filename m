From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aube: init at 1.8.0
Date: Sat, 02 May 2026 10:33:44 +0000
Message-ID: <511999.c4363600137@nixpkgs.nixlore.dev>
In-Reply-To: <511999@nixpkgs.nixlore.dev>
References: <511999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511999#issuecomment-4363600137
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#511999](https://github.com/NixOS/nixpkgs/pull/511999)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511999`
Commit: [`27b4514657a16cf0302e42a8b862becd0c7dfefc`](https://github.com/NixOS/nixpkgs/commit/27b4514657a16cf0302e42a8b862becd0c7dfefc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/27b4514657a16cf0302e42a8b862becd0c7dfefc..pull/511999/head))
Merge: [`77b0b034e9598da0ab86977f8a71346f1e1a1a77`](https://github.com/NixOS/nixpkgs/commit/77b0b034e9598da0ab86977f8a71346f1e1a1a77)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/25249009948

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/m0c561al33xgwzwildhj9lwzq3vqlj6r-aube-1.6.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/dglc9j5iz9wlk1gzny2h7k9msq9zxizm-aube-1.6.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511999-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6r9bldq2qh3kwxw1j1lr3mij3r8i12jz-aube-1.6.2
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
