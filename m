From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.15.5 -> 3.16.0
Date: Sat, 05 Sep 2026 04:39:53 +0000
Message-ID: <560099.c5549395139@nixpkgs.nixlore.dev>
In-Reply-To: <560099@nixpkgs.nixlore.dev>
References: <560099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560099#issuecomment-5549395139
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560099`
Commit: [`6ef9a1072134e5e2843424ebe6206cb301c96733`](https://github.com/NixOS/nixpkgs/commit/6ef9a1072134e5e2843424ebe6206cb301c96733) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ef9a1072134e5e2843424ebe6206cb301c96733..pull/560099/head))
Merge: [`49d53b61a07b98c801dd4b81c9104d19a45db513`](https://github.com/NixOS/nixpkgs/commit/49d53b61a07b98c801dd4b81c9104d19a45db513)

Triggered by @chillcicada (116548943)
Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/33943433979/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/mc1wz8rpk59jxkmvp7lw8cx3k2kq5wdd-ovito-3.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://chillcicada.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    chillcicada.cachix.org-1:nW+OhwrpD0z5oGcBFt/aLEtzN94XcJBm81/cAHsEwVU=
  ' \
  /nix/store/6s0bj8g03wbhbnlkpf5nd3q3lxdm256k-ovito-3.16.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ovito

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ovito
