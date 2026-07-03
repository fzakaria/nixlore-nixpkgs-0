From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: init at 0.5.26
Date: Fri, 03 Jul 2026 08:24:01 +0000
Message-ID: <537759.c4874275088@nixpkgs.nixlore.dev>
In-Reply-To: <537759@nixpkgs.nixlore.dev>
References: <537759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537759#issuecomment-4874275088
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 537759`
Commit: [`e45fc604f7cbe79099d6739746728dadc1a89b5c`](https://github.com/NixOS/nixpkgs/commit/e45fc604f7cbe79099d6739746728dadc1a89b5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e45fc604f7cbe79099d6739746728dadc1a89b5c..pull/537759/head))
Merge: [`ed35308786226e74a3e204e63101b97bed6fd352`](https://github.com/NixOS/nixpkgs/commit/ed35308786226e74a3e204e63101b97bed6fd352)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/28647989755/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/c5s76dmj34hiw1npyz6rg593f9d6gc0s-folia-major-0.5.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/zvpmpsgbnv4k29pgpx3vfqm912ninrhk-folia-major-0.5.19
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- folia-major

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- folia-major
